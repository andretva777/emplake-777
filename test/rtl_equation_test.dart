import 'package:emplake/game/game_controller.dart';
import 'package:emplake/ui/game/equation_line.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_harness.dart';

/// Nos idiomas da direita para a esquerda o app fica espelhado, mas a
/// equação é matemática: a linha de peças continua da esquerda para a
/// direita, na ordem da placa, como a fórmula e a balança.
void main() {
  Future<ProviderContainer> pumpRtl(WidgetTester tester, String lang) =>
      pumpApp(
        tester,
        prefs: {
          'settings.language': lang,
          'game.demo': savedClassic('2946', '2=9+4+6'),
        },
      );

  for (final lang in ['ar', 'ur', 'pa']) {
    testWidgets('em $lang as peças ficam da esquerda para a direita',
        (tester) async {
      final c = await pumpRtl(tester, lang);
      final pieces = c.read(gameProvider).pieces;
      expect(lineOf(pieces), '2=9+4+6');
      final xs = [
        for (final p in pieces)
          tester.getCenter(find.byKey(EquationLine.valueKeyFor(p))).dx,
      ];
      for (var i = 1; i < xs.length; i++) {
        expect(xs[i], greaterThan(xs[i - 1]), reason: 'peça $i em $lang');
      }
    });
  }

  testWidgets('em árabe, o cursor aparece do lado tocado da peça',
      (tester) async {
    final c = await pumpRtl(tester, 'ar');
    final two = c.read(gameProvider).pieces.first;
    final center = tester.getCenter(find.byKey(EquationLine.valueKeyFor(two)));
    await tester.tapAt(center + const Offset(12, 0));
    await tester.pump();
    expect(c.read(gameProvider).caret, 1);
    final caret = tester.getCenter(find.byKey(const ValueKey('caret')));
    expect(caret.dx, greaterThan(center.dx));
  });
}
