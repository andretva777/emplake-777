import 'package:flutter/material.dart';

import '../../game/plate_difficulty.dart';
import '../../l10n/app_localizations.dart';
import '../l10n_extensions.dart';

/// Cor de cada dificuldade: do verde (fácil) ao roxo (extrema).
Color difficultyColor(PlateDifficulty difficulty, Brightness brightness) {
  final base = switch (difficulty) {
    PlateDifficulty.easy => const Color(0xFF2E7D32),
    PlateDifficulty.intermediate => const Color(0xFF1565C0),
    PlateDifficulty.hard => const Color(0xFFE65100),
    PlateDifficulty.veryHard => const Color(0xFFC62828),
    PlateDifficulty.hardest => const Color(0xFF6A1B9A),
  };
  // No tema escuro, um tom mais claro para manter o contraste.
  return brightness == Brightness.dark
      ? Color.lerp(base, Colors.white, 0.45)!
      : base;
}

/// Selo com a dificuldade da placa em jogo (em todos os modos).
class DifficultyBadge extends StatelessWidget {
  const DifficultyBadge(this.difficulty, {super.key});

  final PlateDifficulty difficulty;

  static ValueKey<(String, String)> keyFor(PlateDifficulty difficulty) =>
      ValueKey(('difficulty-badge', difficulty.name));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final color = difficultyColor(difficulty, theme.brightness);
    final name = l10n.difficultyName(difficulty);
    final bonus = l10n.difficultyBonus(difficulty.bonus);
    return Tooltip(
      message: '${l10n.difficultyLabel}: $name · $bonus',
      excludeFromSemantics: true,
      child: Semantics(
        label: '${l10n.difficultyLabel}: $name, $bonus',
        excludeSemantics: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: color.withValues(alpha: 0.55)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Level(difficulty: difficulty, color: color),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    difficulty.bonus > 0 ? '$name  +${difficulty.bonus}' : name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Cinco barrinhas, acesas até a dificuldade (lê-se sem saber o idioma).
class _Level extends StatelessWidget {
  const _Level({required this.difficulty, required this.color});

  final PlateDifficulty difficulty;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 0; i < PlateDifficulty.values.length; i++)
          Container(
            width: 3,
            height: 5.0 + 2 * i,
            margin: const EdgeInsetsDirectional.only(end: 1.5),
            decoration: BoxDecoration(
              color: i <= difficulty.index
                  ? color
                  : color.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
      ],
    );
  }
}

/// Escolha da dificuldade das placas sorteadas no modo aleatório: um botão
/// que abre um menu com "Qualquer" e as cinco dificuldades (com o bônus).
class DifficultyPicker extends StatelessWidget {
  const DifficultyPicker({
    super.key,
    required this.difficulty,
    required this.onChanged,
  });

  /// Dificuldade escolhida (`null`: qualquer).
  final PlateDifficulty? difficulty;
  final ValueChanged<PlateDifficulty?> onChanged;

  static const buttonKey = ValueKey('difficulty-picker');

  static ValueKey<(String, String)> optionKey(PlateDifficulty? difficulty) =>
      ValueKey(('difficulty-option', difficulty?.name ?? 'any'));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final current = difficulty;
    final currentName = current == null
        ? l10n.difficultyAny
        : l10n.difficultyName(current);

    Widget option(PlateDifficulty? d) {
      final selected = d == current;
      return MenuItemButton(
        key: optionKey(d),
        onPressed: () => onChanged(d),
        leadingIcon: Icon(
          selected
              ? Icons.radio_button_checked_rounded
              : Icons.radio_button_off_rounded,
          color: d == null ? null : difficultyColor(d, theme.brightness),
        ),
        trailingIcon: d == null || d.bonus == 0
            ? null
            : Text(
                '+${d.bonus}',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: difficultyColor(d, theme.brightness),
                  fontWeight: FontWeight.w700,
                ),
              ),
        child: Text(d == null ? l10n.difficultyAny : l10n.difficultyName(d)),
      );
    }

    return MenuAnchor(
      menuChildren: [
        option(null),
        const Divider(height: 8),
        for (final d in PlateDifficulty.values) option(d),
      ],
      builder: (context, controller, _) => Tooltip(
        message: l10n.difficultyLabel,
        excludeFromSemantics: true,
        child: Semantics(
          button: true,
          label: '${l10n.difficultyLabel}: $currentName',
          excludeSemantics: true,
          onTap: () =>
              controller.isOpen ? controller.close() : controller.open(),
          child: FilledButton.tonalIcon(
            key: buttonKey,
            onPressed: () =>
                controller.isOpen ? controller.close() : controller.open(),
            icon: Icon(
              Icons.signal_cellular_alt_rounded,
              color: current == null
                  ? null
                  : difficultyColor(current, theme.brightness),
            ),
            label: Text('${l10n.difficultyShort}: $currentName'),
          ),
        ),
      ),
    );
  }
}
