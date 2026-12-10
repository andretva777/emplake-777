import 'dart:io';

import 'package:emplake/game/plate_difficulty.dart';

/// Ranking real das placas, lido do asset (só nos testes da VM).
final PlateRanking testRanking = PlateRanking.parse(
  File(PlateRanking.asset).readAsStringSync(),
);
