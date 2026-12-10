import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';

import '../../game/tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../settings/app_theme.dart';
import '../l10n_extensions.dart';
import 'board_keys.dart';
import 'drag_payload.dart';

/// Linha em que a equação é montada: os quatro dígitos fixos, o sinal de
/// igual e os operadores soltos pelo jogador.
///
/// A linha tem um cursor (uma barra entre duas peças): tocar numa peça põe o
/// cursor do lado tocado, e as teclas do teclado inserem o operador ali.
/// Operadores (do teclado ou da própria linha) e o `=` também podem ser
/// arrastados. Quem recebe a peça é o cartão inteiro da equação (ver
/// `EquationCard`): ele pergunta a esta linha, por [EquationLineState.nearestGap],
/// qual espaço está mais perto de onde a peça arrastada aparece, e uma marca
/// mostra esse espaço. Assim não é preciso acertar um ponto exato.
class EquationLine extends StatefulWidget {
  const EquationLine({
    super.key,
    required this.pieces,
    required this.caret,
    required this.keys,
    required this.locked,
    required this.solved,
    required this.unit,
    required this.onDrop,
    required this.onCancel,
    required this.onRemove,
    required this.onCaret,
  });

  final List<Piece> pieces;

  /// Posição do cursor (0 a `pieces.length`).
  final int caret;

  /// Chaves das peças (origem da animação de retorno).
  final BoardKeys keys;

  /// Sem edição (placa resolvida).
  final bool locked;
  final bool solved;

  /// Fator de escala das peças (1.0 = tamanho padrão).
  final double unit;

  /// Uma peça foi movida para a posição [gap] (0 a `pieces.length`). Usado
  /// pelas ações de acessibilidade "mover para a esquerda/direita".
  final void Function(DragPayload payload, int gap) onDrop;

  /// Um arrasto de peça da linha terminou fora do cartão da equação;
  /// [pointer] é a posição global do ponteiro.
  final void Function(DragPayload payload, Offset pointer) onCancel;

  /// Remove um operador da linha (ação de acessibilidade).
  final ValueChanged<int> onRemove;

  /// Toque na linha: o cursor vai para a posição indicada.
  final ValueChanged<int> onCaret;

  /// Chave local da peça na linha (para localizá-la nos testes).
  static Key valueKeyFor(Piece piece) => ValueKey(('piece', piece.id));

  /// Largura do espaço entre duas peças (com [unit] = 1).
  static const double gapWidth = 10;

  @override
  State<EquationLine> createState() => EquationLineState();
}

class EquationLineState extends State<EquationLine> {
  /// Espaço em que a peça arrastada entraria (marcado na linha).
  int? _hoverGap;

  @visibleForTesting
  int? get hoverGap => _hoverGap;

  /// Chaves das peças na tela, para medir onde cada uma está.
  final Map<int, GlobalKey> _slotKeys = {};

  /// Marca (ou desmarca, com `null`) o espaço onde a peça entraria.
  void showGap(int? gap) {
    if (_hoverGap == gap || !mounted) return;
    // No celular, um toque leve a cada espaço novo ajuda a sentir o encaixe.
    if (gap != null && dragIsTouch) HapticFeedback.selectionClick();
    setState(() => _hoverGap = gap);
  }

  /// Espaço da linha (0 a `pieces.length`) mais perto do ponto [global], em
  /// coordenadas da tela. `null` se a linha ainda não foi desenhada.
  ///
  /// Cada espaço é representado pelo ponto entre as duas peças vizinhas; um
  /// espaço que fica na quebra de linha do `Wrap` tem dois pontos (fim de uma
  /// linha e começo da outra). A distância vertical pesa mais, para que a
  /// peça fique na fileira em que está.
  int? nearestGap(Offset global) {
    final pieces = widget.pieces;
    if (pieces.isEmpty || widget.locked) return null;
    final slots = <Rect>[];
    for (final piece in pieces) {
      final box = _slotKeys[piece.id]?.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.attached || !box.hasSize) return null;
      slots.add(box.localToGlobal(Offset.zero) & box.size);
    }
    final last = pieces.length - 1;
    final gap = EquationLine.gapWidth * widget.unit;
    // Retângulo só da peça (o slot inclui o espaço à esquerda e, na última
    // peça, também o da direita).
    Rect tile(int i) => Rect.fromLTRB(
      slots[i].left + gap,
      slots[i].top,
      slots[i].right - (i == last ? gap : 0),
      slots[i].bottom,
    );
    bool sameRow(int a, int b) =>
        (slots[a].center.dy - slots[b].center.dy).abs() < slots[b].height / 2;

    final candidates = <(int, Offset)>[];
    for (var i = 0; i <= last; i++) {
      final t = tile(i);
      if (i > 0 && sameRow(i - 1, i)) {
        candidates.add((
          i,
          Offset((tile(i - 1).right + t.left) / 2, t.center.dy),
        ));
      } else {
        candidates.add((i, Offset(t.left - gap / 2, t.center.dy)));
        if (i > 0) {
          final prev = tile(i - 1);
          candidates.add((i, Offset(prev.right + gap / 2, prev.center.dy)));
        }
      }
    }
    final end = tile(last);
    candidates.add((pieces.length, Offset(end.right + gap / 2, end.center.dy)));

    var best = candidates.first.$1;
    var bestDistance = double.infinity;
    for (final (index, point) in candidates) {
      final d = point - global;
      final distance = d.dx * d.dx + 4 * d.dy * d.dy;
      if (distance < bestDistance) {
        bestDistance = distance;
        best = index;
      }
    }
    return best;
  }

  @override
  void didUpdateWidget(EquationLine oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.locked) _hoverGap = null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pieces = widget.pieces;
    final last = pieces.length - 1;
    final ids = {for (final p in pieces) p.id};
    _slotKeys.removeWhere((id, _) => !ids.contains(id));
    // A equação é matemática: mesmo nos idiomas da direita para a esquerda,
    // a linha segue a ordem da placa, como a fórmula e a balança. O cursor,
    // o lado tocado e o encaixe do arrasto também contam da esquerda.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: _line(l10n, pieces, last),
    );
  }

  Widget _line(AppLocalizations l10n, List<Piece> pieces, int last) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: 10 * widget.unit,
      children: [
        for (final (i, piece) in pieces.indexed)
          KeyedSubtree(
            key: _slotKeys.putIfAbsent(
              piece.id,
              () => GlobalKey(debugLabel: 'slot ${piece.id}'),
            ),
            child: _Slot(
              key: EquationLine.valueKeyFor(piece),
              piece: piece,
              keys: widget.keys,
              index: i,
              unit: widget.unit,
              solved: widget.solved,
              locked: widget.locked,
              gapBefore: _hoverGap == i,
              gapAfter: i == last && _hoverGap == pieces.length,
              caretBefore: !widget.locked && widget.caret == i,
              caretAfter:
                  !widget.locked && i == last && widget.caret == pieces.length,
              isLast: i == last,
              l10n: l10n,
              onCaret: widget.onCaret,
              onCancel: widget.onCancel,
              onRemove: piece is OpPiece
                  ? () => widget.onRemove(piece.id)
                  : null,
              onShift: piece is DigitPiece
                  ? null
                  : (delta) => widget.onDrop(
                      DragPayload.fromLine(
                        piece.id,
                        tok: piece is OpPiece ? piece.tok : null,
                      ),
                      // `gap` conta posições antes da remoção da peça.
                      delta < 0 ? i - 1 : i + 2,
                    ),
              canShiftLeft: i > 0,
              canShiftRight: i < last,
            ),
          ),
      ],
    );
  }
}

/// Uma peça com o espaço à sua esquerda (e, na última peça, também à
/// direita). Manter a marca junto da peça evita que ela quebre de linha
/// sozinha.
class _Slot extends StatelessWidget {
  const _Slot({
    super.key,
    required this.piece,
    required this.keys,
    required this.index,
    required this.unit,
    required this.solved,
    required this.locked,
    required this.gapBefore,
    required this.gapAfter,
    required this.caretBefore,
    required this.caretAfter,
    required this.isLast,
    required this.l10n,
    required this.onCaret,
    required this.onCancel,
    required this.onRemove,
    required this.onShift,
    required this.canShiftLeft,
    required this.canShiftRight,
  });

  final Piece piece;
  final BoardKeys keys;
  final int index;
  final double unit;
  final bool solved;
  final bool locked;
  final bool gapBefore;
  final bool gapAfter;

  /// O cursor está antes desta peça (ou depois, na última).
  final bool caretBefore;
  final bool caretAfter;
  final bool isLast;
  final AppLocalizations l10n;
  final ValueChanged<int> onCaret;
  final void Function(DragPayload payload, Offset pointer) onCancel;
  final VoidCallback? onRemove;
  final ValueChanged<int>? onShift;
  final bool canShiftLeft;
  final bool canShiftRight;

  String get _spoken => switch (piece) {
    DigitPiece(:final value) => '$value',
    EqualsPiece() => '=',
    OpPiece(:final tok) => l10n.operatorName(tok) ?? tok.symbol,
  };

  /// Em qual lado desta peça foi o toque: decide onde fica o cursor.
  int _gapFor(BuildContext context, Offset pointer) {
    final box = context.findRenderObject() as RenderBox;
    final local = box.globalToLocal(pointer);
    return local.dx > box.size.width / 2 ? index + 1 : index;
  }

  @override
  Widget build(BuildContext context) {
    final tile = _Tile(
      piece: piece,
      unit: unit,
      solved: solved,
      globalKey: keys.piece(piece),
    );

    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Gap(active: gapBefore, caret: caretBefore, unit: unit),
        _draggable(context, tile),
        if (isLast) _Gap(active: gapAfter, caret: caretAfter, unit: unit),
      ],
    );

    if (!locked) {
      // Tocar põe o cursor do lado tocado da peça.
      content = MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (details) =>
              onCaret(_gapFor(context, details.globalPosition)),
          child: content,
        ),
      );
    }

    final shift = onShift;
    return Semantics(
      label: _spoken,
      excludeSemantics: true,
      // Ativar a peça põe o cursor logo depois dela.
      onTap: locked ? null : () => onCaret(index + 1),
      customSemanticsActions: locked
          ? null
          : {
              if (shift != null && canShiftLeft)
                CustomSemanticsAction(label: l10n.moveLeft): () => shift(-1),
              if (shift != null && canShiftRight)
                CustomSemanticsAction(label: l10n.moveRight): () => shift(1),
              CustomSemanticsAction(label: l10n.removeOperator): ?onRemove,
            },
      child: content,
    );
  }

  Widget _draggable(BuildContext context, Widget tile) {
    final piece = this.piece;
    if (locked || piece is DigitPiece) return tile;
    final payload = DragPayload.fromLine(
      piece.id,
      tok: piece is OpPiece ? piece.tok : null,
    );
    return MouseRegion(
      cursor: SystemMouseCursors.grab,
      child: DragPointerKind(
        child: Draggable<DragPayload>(
          data: payload,
          maxSimultaneousDrags: 1,
          dragAnchorStrategy: dragAnchor,
          feedback: DragFeedback(payload: payload),
          childWhenDragging: Opacity(
            opacity: 0.25,
            child: _Tile(piece: piece, unit: unit, solved: solved, pop: false),
          ),
          // Solto fora do cartão da equação: a peça volta ao teclado.
          onDragEnd: (details) {
            if (!details.wasAccepted) {
              onCancel(payload, pointerOf(details.offset));
            }
          },
          child: tile,
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.piece,
    required this.unit,
    required this.solved,
    this.globalKey,
    this.pop = true,
  });

  final Piece piece;
  final double unit;
  final bool solved;

  /// Chave global da peça (só uma instância por vez pode usá-la).
  final GlobalKey? globalKey;

  /// Anima a entrada do operador.
  final bool pop;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final piece = this.piece;

    final (
      String label,
      Color background,
      Color foreground,
      double minWidth,
      double height,
      double fontSize,
      double radius,
    ) = switch (piece) {
      DigitPiece(:final value) => (
        '$value',
        solved ? scheme.tertiary : scheme.primary,
        solved ? scheme.onTertiary : scheme.onPrimary,
        46.0,
        60.0,
        32.0,
        12.0,
      ),
      EqualsPiece() => (
        '=',
        scheme.surface,
        solved ? scheme.tertiary : scheme.primary,
        40.0,
        48.0,
        30.0,
        24.0,
      ),
      OpPiece(:final tok) => (
        tok.symbol,
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
        34.0,
        48.0,
        24.0,
        10.0,
      ),
    };

    final tile = AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      constraints: BoxConstraints(minWidth: minWidth * unit),
      height: height * unit,
      padding: EdgeInsets.symmetric(horizontal: 6 * unit),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius * unit),
        border: piece is EqualsPiece
            ? Border.all(color: foreground, width: 2.5 * unit)
            : null,
        boxShadow: piece is DigitPiece
            ? const [
                BoxShadow(
                  color: Color(0x30000000),
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: Text(
        label,
        textScaler: TextScaler.noScaling,
        style: mathStyle(context, size: fontSize * unit, color: foreground),
      ),
    );

    if (piece is! OpPiece || !pop) return tile;

    // Operadores entram com um pequeno "pop".
    return TweenAnimationBuilder<double>(
      key: globalKey,
      tween: Tween(begin: 0.3, end: 1),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 260),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: tile,
    );
  }
}

/// Espaço entre peças. Ocupa sempre a mesma largura para que a linha não
/// "pule" durante o arrasto; quando ativo, mostra onde a peça arrastada
/// entraria. Também é onde o cursor aparece.
class _Gap extends StatelessWidget {
  const _Gap({required this.active, required this.caret, required this.unit});

  /// Uma peça arrastada entraria aqui.
  final bool active;

  /// O cursor está aqui.
  final bool caret;
  final double unit;

  /// Chave do cursor (para localizá-lo nos testes).
  static const caretKey = ValueKey('caret');

  /// Quanto a marca de soltura passa da linha, em cima e embaixo: a peça
  /// arrastada fica bem em cima do espaço e esconderia uma marca do tamanho
  /// da linha.
  static const double _overhang = 16;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final showCaret = caret && !active;
    final height = 60 * unit;
    final dot = 11 * unit;
    final reach = height + 2 * _overhang * unit;

    // Marca de soltura: barra mais alta que a linha, com pontas redondas.
    final marker = AnimatedScale(
      scale: active ? 1 : 0,
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOutBack,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Dot(size: dot, color: scheme.tertiary),
          Container(
            width: 4 * unit,
            height: reach - 2 * dot,
            color: scheme.tertiary,
          ),
          _Dot(size: dot, color: scheme.tertiary),
        ],
      ),
    );

    return SizedBox(
      width: 10 * unit,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          AnimatedContainer(
            key: showCaret ? caretKey : null,
            duration: const Duration(milliseconds: 120),
            width: 3 * unit,
            height: showCaret ? height : 0,
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          OverflowBox(
            maxHeight: reach,
            maxWidth: dot,
            child: IgnorePointer(child: marker),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
