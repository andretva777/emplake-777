import 'package:emplake/account/avatar.dart';
import 'package:emplake/core/providers.dart';
import 'package:emplake/ui/account_sheet.dart';
import 'package:emplake/ui/widgets/account_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_harness.dart';
import 'fakes.dart';

/// Avatar mostrado no botão de conta do topo.
Finder topAvatar(AppAvatar? avatar) => find.descendant(
      of: find.byKey(AccountButton.buttonKey),
      matching: find.byKey(AccountAvatar.keyFor(avatar)),
    );

void main() {
  testWidgets('sem avatar, o topo mostra a inicial e abre a conta',
      (tester) async {
    await pumpApp(tester);
    expect(find.byKey(AccountButton.buttonKey), findsOneWidget);
    expect(topAvatar(null), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(AccountButton.buttonKey),
        matching: find.text('D'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.byKey(AccountButton.buttonKey));
    await settle(tester);
    expect(find.text('Conectado como demo@example.com'), findsWidgets);
    expect(find.text('Escolha seu avatar'), findsOneWidget);
    for (final a in AppAvatar.values) {
      expect(find.byKey(AccountPanel.optionKey(a)), findsOneWidget);
    }
    expect(find.byKey(AccountPanel.signOutKey), findsOneWidget);
  });

  testWidgets('escolher um avatar troca o do topo e salva na nuvem',
      (tester) async {
    final repo = FakeProgressRepository();
    final c = await pumpApp(tester, repo: repo);
    await tester.tap(find.byKey(AccountButton.buttonKey));
    await settle(tester);

    await tester.tap(find.byKey(AccountPanel.optionKey(AppAvatar.f3)));
    await settle(tester);

    expect(c.read(avatarProvider), AppAvatar.f3);
    expect(repo.savedAvatars, ['f3']);
    expect(
      c.read(sharedPrefsProvider).getString(AvatarController.prefsKey('demo')),
      'f3',
    );
    expect(topAvatar(AppAvatar.f3), findsOneWidget);
  });

  testWidgets('o avatar salvo na nuvem aparece ao abrir o app',
      (tester) async {
    final c = await pumpApp(tester, repo: FakeProgressRepository(avatar: 'm2'));
    expect(c.read(avatarProvider), AppAvatar.m2);
    expect(topAvatar(AppAvatar.m2), findsOneWidget);
  });

  testWidgets('falha ao salvar avisa e mantém a escolha no aparelho',
      (tester) async {
    final c = await pumpApp(
      tester,
      repo: FakeProgressRepository(failWrites: true),
    );
    await tester.tap(find.byKey(AccountButton.buttonKey));
    await settle(tester);
    await tester.tap(find.byKey(AccountPanel.optionKey(AppAvatar.m4)));
    await settle(tester);
    expect(c.read(avatarProvider), AppAvatar.m4);
    expect(find.textContaining('só neste aparelho'), findsOneWidget);
  });

  testWidgets('no celular a conta abre como painel inferior', (tester) async {
    await pumpApp(tester, size: const Size(360, 740));
    await tester.tap(find.byKey(AccountButton.buttonKey));
    await settle(tester);
    expect(find.byType(BottomSheet), findsOneWidget);
    // Cinco por linha: femininos numa, masculinos na outra.
    double rowOf(AppAvatar a) =>
        tester.getCenter(find.byKey(AccountPanel.optionKey(a))).dy;
    for (final a in [AppAvatar.f2, AppAvatar.f3, AppAvatar.f4, AppAvatar.f5]) {
      expect(rowOf(a), rowOf(AppAvatar.f1), reason: a.id);
    }
    for (final a in [AppAvatar.m2, AppAvatar.m3, AppAvatar.m4, AppAvatar.m5]) {
      expect(rowOf(a), rowOf(AppAvatar.m1), reason: a.id);
    }
    expect(rowOf(AppAvatar.m1), greaterThan(rowOf(AppAvatar.f1)));
    await tester.tap(find.byKey(AccountPanel.optionKey(AppAvatar.f1)));
    await settle(tester);
    expect(topAvatar(AppAvatar.f1), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final width in [320.0, 360.0]) {
    testWidgets('o topo cabe em ${width.toInt()} px em todas as páginas',
        (tester) async {
      await pumpApp(tester, size: Size(width, 640));
      for (final page in ['Progresso', 'Configurações', 'Jogo']) {
        await tester.tap(find.byTooltip(page).last);
        await settle(tester);
        expect(tester.takeException(), isNull, reason: page);
        final button = find.byKey(AccountButton.buttonKey);
        expect(button, findsOneWidget, reason: page);
        final rect = tester.getRect(button);
        expect(rect.right <= width && rect.top >= 0, isTrue,
            reason: '$page: $rect');
      }
    });
  }
}
