import 'package:emplake/game/adventure_controller.dart';
import 'package:emplake/game/game_controller.dart';
import 'package:emplake/game/plate_difficulty.dart';
import 'package:emplake/game/tokens.dart';
import 'package:emplake/ui/game/difficulty_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_harness.dart';
import 'ranking.dart';

void main() {
  Finder badge(PlateDifficulty d) => find.byKey(DifficultyBadge.keyFor(d));

  testWidgets('o selo mostra a dificuldade da placa nos três modos', (
    tester,
  ) async {
    final c = await pumpApp(
      tester,
      prefs: {'game.demo': savedClassic('0356', '03=56')},
    );
    // Aleatório: 0356 é difícil (+2).
    expect(badge(PlateDifficulty.hard), findsOneWidget);
    expect(find.text('Difícil  +2'), findsOneWidget);

    // Específico.
    await tester.tap(find.text('Específico'));
    await settle(tester);
    await tester.enterText(find.byType(TextField), '8131');
    await tester.pump();
    await tester.tap(find.text('Jogar'));
    await settle(tester);
    expect(c.read(gameProvider).plate, '8131');
    expect(badge(testRanking.difficultyOf('8131')), findsOneWidget);
    // A escolha da dificuldade é só do modo aleatório.
    expect(find.byKey(DifficultyPicker.buttonKey), findsNothing);

    // Aventura.
    await tester.tap(find.text('Aventura'));
    await settle(tester);
    await tester.tap(find.text('Começar aventura'));
    await settle(tester);
    final plate = c.read(adventureProvider).plate!;
    expect(badge(testRanking.difficultyOf(plate)), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('escolher a dificuldade sorteia placas dela', (tester) async {
    final c = await pumpApp(
      tester,
      prefs: {'game.demo': savedClassic('8131', '81=31')},
    );
    expect(find.text('Placa: Qualquer'), findsOneWidget);

    await tester.tap(find.byKey(DifficultyPicker.buttonKey));
    await settle(tester);
    // O menu mostra o bônus de cada dificuldade.
    expect(find.text('+5'), findsOneWidget);
    await tester.tap(
      find.byKey(DifficultyPicker.optionKey(PlateDifficulty.veryHard)),
    );
    await settle(tester);

    final plate = c.read(gameProvider).plate!;
    expect(testRanking.difficultyOf(plate), PlateDifficulty.veryHard);
    expect(badge(PlateDifficulty.veryHard), findsOneWidget);
    expect(find.text('Placa: Muito difícil'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('sem placas na dificuldade, avisa e deixa trocar', (
    tester,
  ) async {
    final c = await pumpApp(
      tester,
      prefs: {'game.demo': savedClassic('8131', '81=31')},
    );
    c.read(gameProvider.notifier).setLevel(Level.hard);
    await settle(tester);

    await tester.tap(find.byKey(DifficultyPicker.buttonKey));
    await settle(tester);
    await tester.tap(
      find.byKey(DifficultyPicker.optionKey(PlateDifficulty.hard)),
    );
    await settle(tester);
    expect(c.read(gameProvider).exhausted, isTrue);
    expect(
      find.textContaining('Não há mais placas de dificuldade Difícil'),
      findsOneWidget,
    );

    // O seletor continua ali para escolher outra.
    await tester.tap(find.byKey(DifficultyPicker.buttonKey));
    await settle(tester);
    await tester.tap(find.byKey(DifficultyPicker.optionKey(null)));
    await settle(tester);
    expect(c.read(gameProvider).plate, isNotNull);
    expect(find.text('Verificar'), findsOneWidget);
  });

  testWidgets('acertar uma placa difícil soma o bônus', (tester) async {
    final c = await pumpApp(
      tester,
      prefs: {'game.demo': savedClassic('0356', '0=3!*5!-6!')},
    );
    await tester.tap(find.text('Verificar'));
    await settle(tester);
    expect(find.text('Correto! +3 pontos'), findsWidgets);
    expect(c.read(gameProvider).score, 3);
  });

  for (final width in [320.0, 360.0]) {
    testWidgets('os seletores e o selo cabem em ${width.toInt()} px', (
      tester,
    ) async {
      await pumpApp(
        tester,
        size: Size(width, 640),
        prefs: {
          'game.demo': savedClassic('0697', '06=97'),
          'settings.language': 'ru', // nomes longos
        },
      );
      expect(badge(PlateDifficulty.veryHard), findsOneWidget);
      expect(find.byKey(DifficultyPicker.buttonKey), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a ajuda explica a dificuldade da placa', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byTooltip('Ajuda'));
    await settle(tester);
    expect(find.text('Dificuldade da placa'), findsOneWidget);
    expect(find.textContaining('+5 extrema'), findsOneWidget);
  });
}
