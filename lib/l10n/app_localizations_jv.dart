// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Javanese (`jv`).
class AppLocalizationsJv extends AppLocalizations {
  AppLocalizationsJv([String locale = 'jv']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'Gunakna papat angka ing plat nomer kanggo nggawe persamaan sing bener.';

  @override
  String get groupMembersTitle => 'Anggota klompok';

  @override
  String get languageLabel => 'Basa';

  @override
  String get navGame => 'Dolanan';

  @override
  String get navProgress => 'Kemajuan';

  @override
  String get navHelp => 'Pitulung';

  @override
  String get navSettings => 'Setelan';

  @override
  String get levelLabel => 'Tingkat';

  @override
  String get levelEasy => 'Gampang';

  @override
  String get levelIntermediate => 'Tengah';

  @override
  String get levelAdvanced => 'Lanjut';

  @override
  String get levelHard => 'Angel';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points poin saben plat',
      one: '$points poin saben plat',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'BRASIL';

  @override
  String get leftSide => 'Sisih kiwa';

  @override
  String get rightSide => 'Sisih tengen';

  @override
  String get formulaLabel => 'Rumus';

  @override
  String get operatorsLabel => 'Operator';

  @override
  String get editHint =>
      'Tutul ing antarane potongan kanggo nyelehake kursor, banjur tutul operator kanggo nglebokake ing kono (utawa seret operator menyang baris).';

  @override
  String get verify => 'Priksa';

  @override
  String get skip => 'Liwati';

  @override
  String get nextPlate => 'Plat sabanjure';

  @override
  String get clear => 'Resiki';

  @override
  String get deleteOperator => 'Busak';

  @override
  String get moveLeft => 'Pindhah ngiwa';

  @override
  String get moveRight => 'Pindhah nengen';

  @override
  String get removeOperator => 'Balekake menyang papan tombol';

  @override
  String get soundOn => 'Swara urip';

  @override
  String get soundOff => 'Swara mati';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Bener! +$points poin',
      one: 'Bener! +$points poin',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'Sisih-sisihe beda: $left ≠ $right';
  }

  @override
  String get saveError =>
      'Ora bisa nyimpen ing mega. Priksa sambungan sampeyan.';

  @override
  String get errEmptySide =>
      'Saben sisih tandha padha karo butuh paling ora siji angka.';

  @override
  String get errMissingOperator =>
      'Ana operator sing kurang ing antarane rong nilai (angka ora kena digabung).';

  @override
  String get errMissingOperand =>
      'Ana operator sing ora duwe nilai kanggo dioperasikake.';

  @override
  String errUnbalanced(String symbol) {
    return 'Simbol $symbol ora duwe pasangane.';
  }

  @override
  String get errUnexpected => 'Ekspresine durung jangkep.';

  @override
  String get errDivisionByZero => 'Dibagi nol.';

  @override
  String get errNonIntegerDivision =>
      'Ing tingkat iki, asil pambagian kudu wilangan bunder.';

  @override
  String get errNegativeRoot =>
      'Ora ana oyod kuadrat nyata saka wilangan negatif.';

  @override
  String get errInvalidFactorial =>
      'Faktorial mung kanggo wilangan bunder saka 0 nganti 17.';

  @override
  String get errInvalidPower => 'Pangkat iki ora duwe asil nyata.';

  @override
  String get errOverflow => 'Asile kegedhen.';

  @override
  String errNotAllowed(String symbol) {
    return 'Operator $symbol ora diidini ing tingkat iki.';
  }

  @override
  String get skipDialogTitle => 'Plat diliwati';

  @override
  String get skipSolutionIntro => 'Salah siji solusi sing bisa yaiku:';

  @override
  String get continueLabel => 'Terusake';

  @override
  String get close => 'Tutup';

  @override
  String get cancel => 'Batal';

  @override
  String get loadingPlate => 'Lagi milih plat…';

  @override
  String get loadingData => 'Lagi ngemot…';

  @override
  String get loadError => 'Ora bisa ngemot data sampeyan saka mega.';

  @override
  String get retry => 'Coba maneh';

  @override
  String get allSolved =>
      'Sampeyan wis ngrampungake kabeh plat ing tingkat iki!';

  @override
  String get scoreLabel => 'Poin';

  @override
  String get solvedLabel => 'Rampung';

  @override
  String get skippedLabel => 'Diliwati';

  @override
  String get progressTitle => 'Kemajuan';

  @override
  String get solvedPlatesTitle => 'Plat sing wis rampung';

  @override
  String get noSolvedYet => 'Durung ana plat sing rampung. Ayo dolanan!';

  @override
  String get rankingTitle => 'Peringkat';

  @override
  String get rankingEmpty => 'Durung ana skor.';

  @override
  String get rankingYou => 'sampeyan';

  @override
  String get anonymousPlayer => 'Pemain';

  @override
  String get refresh => 'Anyari';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get appearanceSection => 'Tampilan';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Padhang';

  @override
  String get themeDark => 'Peteng';

  @override
  String get fontSize => 'Ukuran aksara';

  @override
  String get fontFamily => 'Jinis aksara';

  @override
  String get fontPreview => 'Conto: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'Werna tema';

  @override
  String get customColor => 'Werna dhewe';

  @override
  String get presetThemes => 'Tema siap pakai';

  @override
  String get presetOcean => 'Segara';

  @override
  String get presetForest => 'Alas';

  @override
  String get presetSunset => 'Srengenge surup';

  @override
  String get presetLavender => 'Lavender';

  @override
  String get presetGraphite => 'Grafit';

  @override
  String get soundSection => 'Swara';

  @override
  String get soundEffects => 'Efek swara';

  @override
  String get soundEffectsSubtitle => 'Mati saka wiwitan';

  @override
  String get languageSection => 'Basa';

  @override
  String get accountSection => 'Akun';

  @override
  String signedInAs(String email) {
    return 'Mlebu minangka $email';
  }

  @override
  String get signOut => 'Metu';

  @override
  String get manageAccount => 'Atur akun';

  @override
  String get chooseAvatar => 'Pilih avatar sampeyan';

  @override
  String avatarLabel(int number) {
    return 'Avatar $number';
  }

  @override
  String get avatarSaveFailed =>
      'Ora bisa nyimpen ing mega. Avatar mung kasimpen ing piranti iki.';

  @override
  String get resetSettings => 'Balekake standar';

  @override
  String get helpTitle => 'Cara dolanan';

  @override
  String get helpGoalTitle => 'Tujuan';

  @override
  String get helpGoal =>
      'Saben plat duwe 4 angka. Tanpa ngowahi urutane, lebokna operator lan selehna tandha = kanggo nggawe persamaan sing bener. Conto: kanthi 8131, √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'Cara nyusun';

  @override
  String get helpHow =>
      'Tutul potongan ing baris kanggo nyelehake kursor (garis werna) ing sisih sing ditutul, banjur tutul operator ing papan tombol kanggo nglebokake ing kono; kursor maju, dadi sampeyan bisa nglebokake sawetara berturut-turut. ⌫ Busak mbusak operator ing sisih kiwa kursor lan Resiki mbusak kabeh. Sampeyan uga bisa nyeret: selehna operator ing antarane rong potongan, seret tandha = kanggo mindhah, utawa seret operator metu saka baris kanggo njupuk.';

  @override
  String get helpScaleTitle => 'Timbangan';

  @override
  String get helpScale =>
      'Timbangan nuduhake nilai saben sisih. Yen imbang, persamaane bener: tutul Priksa kanggo entuk poin.';

  @override
  String get helpRulesTitle => 'Aturan';

  @override
  String get helpRules =>
      'Angka ora kena digabung (1 lan 2 ora dadi 12) lan kabeh kudu digunakake. Mung tingkat Gampang sing nampa pambagian kanthi asil ora bunder.';

  @override
  String get helpOrderTitle => 'Urutan operasi';

  @override
  String get helpOrder =>
      '* lan / ditindakake sadurunge + lan −. √, ∛ lan − ing ngarep angka mung tumrap angka (utawa kurung) ing sawise: −3**2 = (−3)**2 = 9 lan √9! = (√9)! = 6. ! mung tumrap angka (utawa kurung) ing sadurunge: 2*3! = 2*(3!) = 12. Gunakna kurung kanggo ngowahi urutan: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'Ngliwati';

  @override
  String get helpSkip =>
      'Plate angel banget? Tutul Liwati kanggo ndeleng solusi sing bisa lan entuk plat liyane. Plat sing wis rampung ora bakal bali.';

  @override
  String get helpLevelsTitle => 'Tingkat';

  @override
  String get helpKeyboardTitle => 'Papan ketik';

  @override
  String get helpKeyboard =>
      'Ing komputer, ketik operatore: + - * (utawa x) / ( ) ! ^ (pangkat) | (nilai mutlak), r (√), c (∛), [ ] (lantai) lan kurung kurawal (langit-langit). Backspace mbusak, tombol panah mindhah kursor lan Enter mriksa persamaan (lan pindhah menyang plat sabanjure sawise jawaban bener).';

  @override
  String get opSqrt => 'oyod kuadrat';

  @override
  String get opCbrt => 'oyod kubik';

  @override
  String get opFact => 'faktorial';

  @override
  String get opPow => 'pangkat';

  @override
  String get opAbs => 'nilai mutlak';

  @override
  String get opFloor => 'lantai';

  @override
  String get opCeil => 'langit-langit';

  @override
  String get modeLabel => 'Mode dolanan';

  @override
  String get modeRandom => 'Acak';

  @override
  String get modeSpecific => 'Tartamtu';

  @override
  String get modeAdventure => 'Petualangan';

  @override
  String get correctRepeated =>
      'Bener! Sampeyan wis tau ngrampungake plat iki, dadi ora entuk poin.';

  @override
  String get specificTitle => 'Pilih plat';

  @override
  String get specificPrompt => 'Ketik 4 angka plat sing arep dirampungake.';

  @override
  String get specificField => 'Angka plat';

  @override
  String get specificPlay => 'Dolan';

  @override
  String get specificInvalid => 'Ketik persis 4 angka.';

  @override
  String specificUnsolvable(String level) {
    return 'Plat iki ora duwe solusi ing tingkat $level. Coba tingkat utawa plat liyane.';
  }

  @override
  String get specificAlreadySolved =>
      'Sampeyan wis ngrampungake plat iki: bisa dolanan maneh, nanging ora entuk poin.';

  @override
  String get changePlate => 'Ganti plat';

  @override
  String get moneyLabel => 'Koin';

  @override
  String get adventureSolvedLabel => 'Plat';

  @override
  String get adventurePotLabel => 'Hadiah';

  @override
  String get adventureIntroTitle => 'Mode petualangan';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'Sampeyan miwiti karo $money koin lan mung + − × ÷ lan kurung. Saben jawaban bener entuk koin, lan saya cepet, hadiahe saya gedhe. Priksa sing salah regane $penalty lan ngliwati regane $skip. Tuku operator lanjut supaya luwih gampang. Yen koin entek, petualangane rampung.';
  }

  @override
  String get adventureStart => 'Miwiti petualangan';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rekor: $count plat',
      one: 'Rekor: $count plat',
      zero: 'Rekor: ora ana plat',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: dikunci, regane $price koin';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return 'Tuku $symbol?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'Regane $price koin lan tetep kabukak nganti pungkasan petualangan iki. Sampeyan duwe $money.';
  }

  @override
  String get adventureBuy => 'Tuku';

  @override
  String adventureCantAfford(int missing) {
    return 'Koin ora cukup: kurang $missing.';
  }

  @override
  String rewardMessage(int coins) {
    return 'Bener! +$coins koin';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins koin';
  }

  @override
  String adventureSkip(int cost) {
    return 'Liwati (−$cost)';
  }

  @override
  String get adventureGiveUp => 'Nyerah';

  @override
  String get adventureGiveUpTitle => 'Nyerah saka petualangan?';

  @override
  String get adventureGiveUpBody =>
      'Petualangane rampung saiki; plat sing wis rampung diitung kanggo rekor sampeyan.';

  @override
  String get adventureOverTitle => 'Petualangan rampung';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sampeyan ngrampungake $count plat.',
      one: 'Sampeyan ngrampungake $count plat.',
      zero: 'Ora ana plat sing rampung.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'Rekor anyar!';

  @override
  String get adventureRestart => 'Petualangan anyar';

  @override
  String get statAdventureBest => 'Rekor petualangan';

  @override
  String get helpModesTitle => 'Mode';

  @override
  String get helpModes =>
      'Acak: plat dipilih saka sing durung sampeyan rampungake. Tartamtu: sampeyan ngetik plat sing arep dirampungake. Petualangan: miwiti karo koin lan operator dhasar, entuk koin kanthi ngrampungake, kelangan koin yen salah utawa ngliwati, lan tuku operator lanjut; yen koin entek, dolanan rampung.';

  @override
  String get difficultyLabel => 'Angèle plat';

  @override
  String get difficultyShort => 'Plat';

  @override
  String get difficultyAny => 'Apa waé';

  @override
  String get difficultyEasy => 'Gampang';

  @override
  String get difficultyIntermediate => 'Sedheng';

  @override
  String get difficultyHard => 'Angel';

  @override
  String get difficultyVeryHard => 'Angel banget';

  @override
  String get difficultyHardest => 'Ekstrem';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'bonus +$bonus',
      zero: 'tanpa bonus',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'Ora ana manèh plat kanthi angèl $difficulty sing duwé solusi ing tingkat $level. Pilih angèl utawa tingkat liyané.';
  }

  @override
  String get helpDifficultyTitle => 'Angèle plat';

  @override
  String get helpDifficulty =>
      'Saliyané tingkat, sing nemtokaké operasi sing kena dienggo, saben plat duwé angèl miturut angèlé golèk solusiné: gampang, sedheng, angel, angel banget, utawa ekstrem. Lencana ing sandhingé plat nuduhaké angèlé, lan ing mode acak sampeyan bisa milih angèlé plat sing diundi. Plat sing luwih angel regané poin tambahan: +1 sedheng, +2 angel, +3 angel banget, lan +5 ekstrem.';
}
