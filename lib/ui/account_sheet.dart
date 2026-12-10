import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../account/avatar.dart';
import '../core/providers.dart';
import '../l10n/app_localizations.dart';
import 'widgets/account_button.dart';

/// Abre a conta: painel inferior no celular, diálogo em telas largas.
Future<void> showAccountSheet(BuildContext context) {
  final wide = MediaQuery.sizeOf(context).width >= 600;
  if (wide) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: AccountPanel(
              onSignOut: () => _signOut(context, dialogContext),
              showClose: true,
            ),
          ),
        ),
      ),
    );
  }
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (sheetContext) => SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: AccountPanel(onSignOut: () => _signOut(context, sheetContext)),
    ),
  );
}

void _signOut(BuildContext pageContext, BuildContext sheetContext) {
  Navigator.of(sheetContext).pop();
  // O go_router leva para o login quando a sessão termina.
  FirebaseUIAuth.signOut(context: pageContext);
}

/// Conteúdo da conta: avatar e e-mail, escolha do avatar e o botão de sair.
class AccountPanel extends ConsumerWidget {
  const AccountPanel({
    super.key,
    required this.onSignOut,
    this.showClose = false,
  });

  final VoidCallback onSignOut;
  final bool showClose;

  static const signOutKey = ValueKey('account-sign-out');

  /// Chave da opção de avatar na grade.
  static Key optionKey(AppAvatar avatar) =>
      ValueKey(('avatar-option', avatar.id));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final user = ref.watch(currentUserProvider);
    final selected = ref.watch(avatarProvider);
    final identity = user?.email ?? user?.displayName ?? '';

    Future<void> choose(AppAvatar avatar) async {
      final messenger = ScaffoldMessenger.maybeOf(context);
      final saved = await ref.read(avatarProvider.notifier).select(avatar);
      if (!saved) {
        messenger?.showSnackBar(SnackBar(content: Text(l10n.avatarSaveFailed)));
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showClose)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: IconButton(
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close_rounded),
            ),
          ),
        Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) => ScaleTransition(
              scale: animation,
              child: child,
            ),
            child: AccountAvatar(
              key: ValueKey(selected),
              avatar: selected,
              fallbackText: identity,
              size: 96,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.accountSection,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.signedInAs(identity),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          l10n.chooseAvatar,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        // Cinco por linha (femininos em cima, masculinos embaixo), encolhendo
        // as fotos em telas estreitas.
        LayoutBuilder(
          builder: (context, constraints) {
            const spacing = 8.0;
            final size = ((constraints.maxWidth - 4 * spacing) / 5 -
                    _AvatarOption.ring)
                .clamp(36.0, 56.0);
            return Wrap(
              alignment: WrapAlignment.center,
              spacing: spacing,
              runSpacing: 12,
              children: [
                for (final avatar in AppAvatar.values)
                  _AvatarOption(
                    key: optionKey(avatar),
                    avatar: avatar,
                    size: size,
                    selected: avatar == selected,
                    label: l10n.avatarLabel(avatar.number),
                    onTap: () => choose(avatar),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        FilledButton.tonalIcon(
          key: signOutKey,
          onPressed: onSignOut,
          icon: const Icon(Icons.logout_rounded),
          label: Text(l10n.signOut),
        ),
      ],
    );
  }
}

class _AvatarOption extends StatelessWidget {
  const _AvatarOption({
    super.key,
    required this.avatar,
    required this.size,
    required this.selected,
    required this.label,
    required this.onTap,
  });

  /// Espaço do anel de seleção em volta da foto (borda + folga).
  static const double ring = 12;

  final AppAvatar avatar;
  final double size;
  final bool selected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: Tooltip(
        message: label,
        child: InkResponse(
          onTap: onTap,
          radius: size / 2 + 8,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? scheme.primary : Colors.transparent,
                width: 3,
              ),
            ),
            child: AnimatedScale(
              scale: selected ? 1.0 : 0.92,
              duration: const Duration(milliseconds: 200),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  AccountAvatar(
                    avatar: avatar,
                    fallbackText: '',
                    size: size,
                  ),
                  if (selected)
                    PositionedDirectional(
                      end: -4,
                      bottom: -4,
                      child: Container(
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: scheme.surface, width: 2),
                        ),
                        padding: const EdgeInsets.all(2),
                        child: Icon(
                          Icons.check_rounded,
                          size: 16,
                          color: scheme.onPrimary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
