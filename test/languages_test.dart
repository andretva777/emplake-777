import 'package:emplake/l10n/app_localizations.dart';
import 'package:emplake/l10n/fallback_localizations.dart';
import 'package:emplake/routing/app_router.dart';
import 'package:emplake/settings/settings_controller.dart';
import 'package:emplake/ui/widgets/language_selector.dart';
import 'package:firebase_ui_localizations/firebase_ui_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_harness.dart';

void main() {
  test('são os 23 idiomas pedidos, sem repetir', () {
    expect(AppLanguage.values, hasLength(23));
    final codes = AppLanguage.values.map((l) => l.locale.languageCode).toSet();
    expect(codes, hasLength(23));
    expect(
      AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
      codes,
    );
    expect(
      AppLanguage.values.where((l) => l.rtl).map((l) => l.locale.languageCode),
      unorderedEquals(['ar', 'ur', 'pa']),
    );
  });

  test('plurais e parâmetros aparecem em todos os idiomas', () {
    for (final language in AppLanguage.values) {
      final l10n = lookupAppLocalizations(language.locale);
      final code = language.locale.languageCode;
      expect(l10n.levelPoints(1), isNotEmpty, reason: code);
      expect(l10n.levelPoints(4), contains('4'), reason: code);
      expect(l10n.correctMessage(3), contains('3'), reason: code);
      expect(l10n.adventureBest(0), isNotEmpty, reason: code);
      expect(l10n.adventureOverBody(5), contains('5'), reason: code);
      expect(
        l10n.notEqualMessage('7', '8'),
        allOf(contains('7'), contains('8')),
        reason: code,
      );
      expect(l10n.signedInAs('a@b.c'), contains('a@b.c'), reason: code);
      expect(l10n.errUnbalanced('('), contains('('), reason: code);
    }
  });

  test('os rótulos de login traduzidos têm todas as chaves', () {
    for (final entry in signInLabelsForTesting.entries) {
      expect(
        entry.value.keys.toSet(),
        signInLabelKeys.toSet(),
        reason: entry.key,
      );
    }
  });

  testWidgets('a tela de login tem rótulos e direção certos em cada idioma', (
    tester,
  ) async {
    for (final language in AppLanguage.values) {
      late BuildContext ctx;
      await tester.pumpWidget(
        MaterialApp(
          locale: language.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: [
            ...fallbackLocalizationsDelegates,
            ...AppLocalizations.localizationsDelegates,
            FirebaseUILocalizations.delegate,
          ],
          home: Builder(
            builder: (context) {
              ctx = context;
              return const SizedBox();
            },
          ),
        ),
      );
      await tester.pump();
      final code = language.locale.languageCode;
      final labels = FirebaseUILocalizations.labelsOf(ctx);
      expect(
        FirebaseUILocalizations.of(ctx).locale.languageCode,
        code,
        reason: code,
      );
      if (code != 'en') {
        expect(labels.signInText, isNot('Sign in'), reason: code);
        expect(
          labels.forgotPasswordViewTitle,
          isNot('Forgotten password'),
          reason: code,
        );
      }
      expect(
        Directionality.of(ctx),
        language.rtl ? TextDirection.rtl : TextDirection.ltr,
        reason: code,
      );
      expect(MaterialLocalizations.of(ctx), isNotNull, reason: code);
      expect(tester.takeException(), isNull, reason: code);
    }
  });

  for (final size in [const Size(360, 740), const Size(1280, 800)]) {
    testWidgets('todas as páginas abrem sem erro nos 23 idiomas a '
        '${size.width.toInt()} px', (tester) async {
      for (final language in AppLanguage.values) {
        final code = language.locale.languageCode;
        final c = await pumpApp(
          tester,
          size: size,
          prefs: {'settings.language': code},
        );
        final l10n = lookupAppLocalizations(language.locale);
        final scaffold = find.byType(Scaffold).first;
        expect(
          Directionality.of(tester.element(scaffold)),
          language.rtl ? TextDirection.rtl : TextDirection.ltr,
          reason: code,
        );
        expect(find.text(l10n.verify), findsWidgets, reason: code);
        expect(tester.takeException(), isNull, reason: '$code jogo');

        await tester.tap(find.byTooltip(l10n.navHelp).first);
        await settle(tester);
        expect(find.text(l10n.helpOrderTitle), findsOneWidget, reason: code);
        expect(tester.takeException(), isNull, reason: '$code ajuda');
        await tester.tap(find.text(l10n.close).last);
        await settle(tester);

        for (final route in [AppRoutes.progress, AppRoutes.settings]) {
          c.read(appRouterProvider).go(route);
          await settle(tester);
          expect(tester.takeException(), isNull, reason: '$code $route');
        }
        expect(find.text(l10n.settingsTitle), findsWidgets, reason: code);
        await tester.scrollUntilVisible(
          find.byKey(LanguageSelector.buttonKey),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(tester.takeException(), isNull, reason: code);
        // Desmonta antes do próximo idioma.
        await tester.pumpWidget(const SizedBox());
      }
    });
  }

  testWidgets('o seletor abre a grade com os 23 idiomas e troca na hora', (
    tester,
  ) async {
    final c = await pumpApp(tester, size: const Size(360, 740));
    c.read(appRouterProvider).go(AppRoutes.settings);
    await settle(tester);

    Future<void> openPicker() async {
      final button = find.byKey(LanguageSelector.buttonKey);
      await tester.scrollUntilVisible(
        button,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await Scrollable.ensureVisible(tester.element(button), alignment: 0.5);
      await settle(tester);
      await tester.tap(button);
      await settle(tester);
      expect(find.byType(Dialog), findsOneWidget);
    }

    Finder option(AppLanguage language) =>
        find.byKey(LanguageSelector.optionKey(language));
    final grid = find.descendant(
      of: find.byType(Dialog),
      matching: find.byType(Scrollable),
    );

    Future<void> scrollTo(AppLanguage language, {bool up = false}) async {
      await tester.scrollUntilVisible(
        option(language),
        up ? -64 : 64,
        scrollable: grid.first,
      );
      await settle(tester);
    }

    await openPicker();
    // Todos os 23 estão na grade (ela é preguiçosa: rola até cada um).
    for (final language in AppLanguage.values) {
      await scrollTo(language);
      expect(option(language), findsOneWidget, reason: language.name);
    }
    expect(tester.takeException(), isNull);

    await scrollTo(AppLanguage.german, up: true);
    await tester.tap(option(AppLanguage.german));
    await settle(tester);
    expect(c.read(settingsProvider).language, AppLanguage.german);
    expect(find.byType(Dialog), findsNothing);
    expect(find.text('Einstellungen'), findsWidgets);

    // Um idioma da direita para a esquerda vira o app inteiro.
    await openPicker();
    await scrollTo(AppLanguage.urdu);
    await tester.tap(option(AppLanguage.urdu));
    await settle(tester);
    expect(c.read(settingsProvider).language, AppLanguage.urdu);
    expect(
      Directionality.of(tester.element(find.byType(Scaffold).first)),
      TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
  });
}
