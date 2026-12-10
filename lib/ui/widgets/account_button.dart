import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../account/avatar.dart';
import '../../core/providers.dart';
import '../../l10n/app_localizations.dart';
import '../account_sheet.dart';

/// Foto redonda de um jogador: o avatar escolhido ou, sem escolha, a
/// inicial do nome em um círculo colorido.
class AccountAvatar extends StatelessWidget {
  const AccountAvatar({
    super.key,
    required this.avatar,
    required this.fallbackText,
    this.size = 40,
    this.showEditBadge = false,
  });

  final AppAvatar? avatar;

  /// Texto de onde sai a inicial (e-mail ou nome).
  final String fallbackText;
  final double size;

  /// Mostra um lápis indicando que dá para escolher um avatar.
  final bool showEditBadge;

  /// Chave do avatar do topo (para os testes).
  static Key keyFor(AppAvatar? avatar) => ValueKey(('avatar', avatar?.id));

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final avatar = this.avatar;
    final Widget face;
    if (avatar != null) {
      face = ClipOval(
        child: SvgPicture.asset(
          avatar.asset,
          width: size,
          height: size,
          fit: BoxFit.cover,
          excludeFromSemantics: true,
        ),
      );
    } else {
      final text = fallbackText.trim();
      final initial = text.isEmpty ? '?' : text.characters.first.toUpperCase();
      face = Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: scheme.primary,
        ),
        child: Text(
          initial,
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            color: scheme.onPrimary,
            fontWeight: FontWeight.w800,
            fontSize: size * 0.45,
          ),
        ),
      );
    }

    final child = SizedBox(
      key: keyFor(avatar),
      width: size,
      height: size,
      child: face,
    );
    if (!showEditBadge) return child;

    final badge = size * 0.42;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          child,
          Positioned(
            right: -badge * 0.15,
            bottom: -badge * 0.15,
            child: Container(
              width: badge,
              height: badge,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.secondaryContainer,
                border: Border.all(color: scheme.surface, width: 1.5),
              ),
              child: Icon(
                Icons.edit_rounded,
                size: badge * 0.62,
                color: scheme.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Botão de conta no topo das páginas: abre a conta (avatar, e-mail e sair).
class AccountButton extends ConsumerWidget {
  const AccountButton({super.key});

  static const buttonKey = ValueKey('account-button');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(currentUserProvider);
    final avatar = ref.watch(avatarProvider);
    if (user == null) return const SizedBox.shrink();
    // A Semantics por fora evita que o leitor de tela leia o rótulo duas
    // vezes (o da dica e o do botão).
    return Semantics(
      button: true,
      label: l10n.accountSection,
      excludeSemantics: true,
      onTap: () => showAccountSheet(context),
      child: Tooltip(
        message: l10n.accountSection,
        child: InkResponse(
          key: buttonKey,
          radius: 26,
          onTap: () => showAccountSheet(context),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: AccountAvatar(
              avatar: avatar,
              fallbackText: user.email ?? user.displayName ?? '',
              size: 40,
              showEditBadge: avatar == null,
            ),
          ),
        ),
      ),
    );
  }
}
