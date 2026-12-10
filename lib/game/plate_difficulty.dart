import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Dificuldade de uma placa (dos números, não dos operadores), segundo o
/// ranking do professor (`assets/data/plate_rank.txt`): quanto maior o
/// ranking da placa, mais difícil.
///
/// | ranking | dificuldade |
/// | --- | --- |
/// | 1 a 6 | fácil |
/// | 7 a 11 | intermediária |
/// | 12 a 15 | difícil |
/// | 16 e 17 | muito difícil |
/// | fora do arquivo | a mais difícil |
///
/// Placas mais difíceis rendem [bonus] pontos a mais.
enum PlateDifficulty {
  easy(0),
  intermediate(1),
  hard(2),
  veryHard(3),
  hardest(5);

  const PlateDifficulty(this.bonus);

  /// Pontos somados aos do nível de operadores ao resolver a placa.
  final int bonus;

  /// Dificuldade de uma placa com ranking [rank] (`null`: fora do arquivo).
  static PlateDifficulty ofRank(int? rank) {
    if (rank == null) return hardest;
    if (rank <= 6) return easy;
    if (rank <= 11) return intermediate;
    if (rank <= 15) return hard;
    if (rank <= 17) return veryHard;
    return hardest;
  }

  static PlateDifficulty? fromName(String? name) {
    for (final d in values) {
      if (d.name == name) return d;
    }
    return null;
  }
}

/// Ranking de todas as placas, lido do arquivo do professor.
class PlateRanking {
  PlateRanking(Map<String, int> ranks) : _ranks = Map.unmodifiable(ranks) {
    for (var i = 0; i < 10000; i++) {
      final plate = i.toString().padLeft(4, '0');
      _byDifficulty[difficultyOf(plate)]!.add(plate);
    }
  }

  /// Lê linhas no formato `0427: 4 = 2 + 7 - 0 ... : 3` (placa, uma solução
  /// e o ranking). Linhas fora do formato são ignoradas.
  factory PlateRanking.parse(String text) {
    final line = RegExp(r'^(\d{4}):.*:\s*(\d+)\s*$');
    final ranks = <String, int>{};
    for (final raw in text.split('\n')) {
      final m = line.firstMatch(raw.trimRight());
      if (m != null) ranks[m.group(1)!] = int.parse(m.group(2)!);
    }
    return PlateRanking(ranks);
  }

  /// Caminho do arquivo nos assets.
  static const asset = 'assets/data/plate_rank.txt';

  final Map<String, int> _ranks;
  final Map<PlateDifficulty, List<String>> _byDifficulty = {
    for (final d in PlateDifficulty.values) d: <String>[],
  };

  /// Ranking da placa, ou `null` se ela não está no arquivo.
  int? rankOf(String plate) => _ranks[plate];

  PlateDifficulty difficultyOf(String plate) =>
      PlateDifficulty.ofRank(_ranks[plate]);

  /// Todas as placas (0000 a 9999) de uma dificuldade, em ordem.
  List<String> platesOf(PlateDifficulty difficulty) =>
      List.unmodifiable(_byDifficulty[difficulty]!);
}

/// Ranking das placas. O valor real é carregado dos assets em `main()`.
final plateRankingProvider = Provider<PlateRanking>(
  (ref) => throw UnimplementedError('plateRankingProvider não foi carregado'),
);
