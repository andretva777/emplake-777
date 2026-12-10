import 'package:emplake/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Em mandarim, o nível de operadores é "等级"; "难度" fica só para a
/// dificuldade da placa, para os dois não se confundirem.
void main() {
  test('em mandarim, os textos sobre o nível usam 等级, não 难度', () {
    final l10n = lookupAppLocalizations(const Locale('zh'));
    final aboutLevel = {
      'levelLabel': l10n.levelLabel,
      'errNonIntegerDivision': l10n.errNonIntegerDivision,
      'errNotAllowed': l10n.errNotAllowed('√'),
      'allSolved': l10n.allSolved,
      'helpRules': l10n.helpRules,
      'specificUnsolvable': l10n.specificUnsolvable('困难'),
    };
    for (final MapEntry(:key, :value) in aboutLevel.entries) {
      expect(value, isNot(contains('难度')), reason: key);
      expect(value, contains('等级'), reason: key);
    }
  });
}
