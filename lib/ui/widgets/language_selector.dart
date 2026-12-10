import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../../settings/settings_controller.dart';

/// Bandeira de um idioma.
class LanguageFlag extends StatelessWidget {
  const LanguageFlag(this.language, {super.key, this.height = 20});

  final AppLanguage language;
  final double height;

  @override
  Widget build(BuildContext context) => CountryFlag.fromCountryCode(
    language.countryCode,
    theme: ImageTheme(
      width: height * 1.45,
      height: height,
      shape: const RoundedRectangle(4),
    ),
  );
}

/// Seletor de idioma usado no login e nas configurações: um botão compacto
/// com a bandeira e o nome do idioma atual, que abre a grade com os 23
/// idiomas.
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  static const buttonKey = ValueKey('language-button');

  /// Chave de cada idioma na grade.
  static ValueKey<(String, String)> optionKey(AppLanguage language) =>
      ValueKey(('language', language.name));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = _effective(context, ref);

    // Nos dois lugares em que aparece já há o título "Idioma" logo acima,
    // então o leitor de tela lê só o idioma atual.
    return Semantics(
      button: true,
      label: current.nativeName,
      excludeSemantics: true,
      onTap: () => showLanguagePicker(context),
      child: OutlinedButton(
        key: buttonKey,
        onPressed: () => showLanguagePicker(context),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          padding: const EdgeInsetsDirectional.only(start: 14, end: 8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            LanguageFlag(current, height: 18),
            const SizedBox(width: 10),
            Flexible(
              child: Text(current.nativeName, overflow: TextOverflow.ellipsis),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.arrow_drop_down_rounded),
          ],
        ),
      ),
    );
  }
}

/// Idioma em uso: o escolhido, ou, sem escolha, o que o dispositivo resolveu.
AppLanguage _effective(BuildContext context, WidgetRef ref) =>
    ref.watch(settingsProvider.select((s) => s.language)) ??
    AppLanguage.fromCode(Localizations.localeOf(context).languageCode) ??
    AppLanguage.english;

/// Abre a grade de idiomas. Tocar num idioma troca na hora e fecha.
Future<void> showLanguagePicker(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (context) => const _LanguageDialog(),
  );
}

class _LanguageDialog extends ConsumerWidget {
  const _LanguageDialog();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final current = _effective(context, ref);
    final size = MediaQuery.sizeOf(context);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 640,
          maxHeight: size.height * 0.85,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 20, 8, 8),
              child: Row(
                children: [
                  Icon(
                    Icons.translate_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.languageLabel,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.close,
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            Flexible(
              child: GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,
                  mainAxisExtent: 56,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: AppLanguage.values.length,
                itemBuilder: (context, i) {
                  final language = AppLanguage.values[i];
                  return _LanguageOption(
                    key: LanguageSelector.optionKey(language),
                    language: language,
                    selected: language == current,
                    onTap: () {
                      ref.read(settingsProvider.notifier).setLanguage(language);
                      Navigator.of(context).pop();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    super.key,
    required this.language,
    required this.selected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: BorderSide(
        color: selected ? scheme.primary : scheme.outlineVariant,
        width: selected ? 2 : 1,
      ),
    );
    return Semantics(
      selected: selected,
      child: Material(
        color: selected ? scheme.primaryContainer : Colors.transparent,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                LanguageFlag(language, height: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    language.nativeName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected ? scheme.onPrimaryContainer : null,
                      fontWeight: selected ? FontWeight.w600 : null,
                    ),
                  ),
                ),
                if (selected)
                  Icon(
                    Icons.check_circle_rounded,
                    size: 20,
                    color: scheme.primary,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
