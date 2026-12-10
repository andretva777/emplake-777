import 'package:emplake/game/plate_difficulty.dart';
import 'package:flutter_test/flutter_test.dart';

import 'ranking.dart';

void main() {
  test('faixas do ranking', () {
    expect(PlateDifficulty.ofRank(1), PlateDifficulty.easy);
    expect(PlateDifficulty.ofRank(6), PlateDifficulty.easy);
    expect(PlateDifficulty.ofRank(7), PlateDifficulty.intermediate);
    expect(PlateDifficulty.ofRank(11), PlateDifficulty.intermediate);
    expect(PlateDifficulty.ofRank(12), PlateDifficulty.hard);
    expect(PlateDifficulty.ofRank(15), PlateDifficulty.hard);
    expect(PlateDifficulty.ofRank(16), PlateDifficulty.veryHard);
    expect(PlateDifficulty.ofRank(17), PlateDifficulty.veryHard);
    expect(PlateDifficulty.ofRank(null), PlateDifficulty.hardest);
    expect(PlateDifficulty.values.map((d) => d.bonus), [0, 1, 2, 3, 5]);
  });

  test('lê o arquivo do professor com as contagens dele', () {
    final r = testRanking;
    // allSolutions-9676-rank-count.txt: 2..6 = 7372, 7..11 = 2018,
    // 12..15 = 260, 16..17 = 26; 9676 placas no total.
    expect(r.platesOf(PlateDifficulty.easy), hasLength(7372));
    expect(r.platesOf(PlateDifficulty.intermediate), hasLength(2018));
    expect(r.platesOf(PlateDifficulty.hard), hasLength(260));
    expect(r.platesOf(PlateDifficulty.veryHard), hasLength(26));
    expect(r.platesOf(PlateDifficulty.hardest), hasLength(10000 - 9676));

    expect(r.rankOf('0000'), 2);
    expect(r.rankOf('9997'), 10);
    expect(r.difficultyOf('9997'), PlateDifficulty.intermediate);
    expect(r.difficultyOf('9999'), PlateDifficulty.easy);
  });

  test('placas fora do arquivo são as mais difíceis', () {
    final r = PlateRanking.parse('0427: 4 = 2 + 7 - 0 - 5 : 3\nlixo\n');
    expect(r.rankOf('0427'), 3);
    expect(r.difficultyOf('0427'), PlateDifficulty.easy);
    expect(r.rankOf('1234'), isNull);
    expect(r.difficultyOf('1234'), PlateDifficulty.hardest);
    expect(r.platesOf(PlateDifficulty.hardest), hasLength(9999));
  });
}
