// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'Gamitin ang apat na numero ng plaka para bumuo ng tamang pagkakapantay.';

  @override
  String get groupMembersTitle => 'Mga miyembro ng grupo';

  @override
  String get languageLabel => 'Wika';

  @override
  String get navGame => 'Laro';

  @override
  String get navProgress => 'Progreso';

  @override
  String get navHelp => 'Tulong';

  @override
  String get navSettings => 'Mga setting';

  @override
  String get levelLabel => 'Antas';

  @override
  String get levelEasy => 'Madali';

  @override
  String get levelIntermediate => 'Katamtaman';

  @override
  String get levelAdvanced => 'Abante';

  @override
  String get levelHard => 'Mahirap';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points puntos bawat plaka',
      one: '$points puntos bawat plaka',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'BRAZIL';

  @override
  String get leftSide => 'Kaliwang panig';

  @override
  String get rightSide => 'Kanang panig';

  @override
  String get formulaLabel => 'Pormula';

  @override
  String get operatorsLabel => 'Mga operator';

  @override
  String get editHint =>
      'I-tap sa pagitan ng mga piraso para ilagay ang cursor, saka i-tap ang isang operator para isingit ito roon (o i-drag ang operator papunta sa hanay).';

  @override
  String get verify => 'Suriin';

  @override
  String get skip => 'Laktawan';

  @override
  String get nextPlate => 'Susunod na plaka';

  @override
  String get clear => 'Linisin';

  @override
  String get deleteOperator => 'Burahin';

  @override
  String get moveLeft => 'Ilipat pakaliwa';

  @override
  String get moveRight => 'Ilipat pakanan';

  @override
  String get removeOperator => 'Ibalik sa keypad';

  @override
  String get soundOn => 'Naka-on ang tunog';

  @override
  String get soundOff => 'Naka-off ang tunog';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Tama! +$points puntos',
      one: 'Tama! +$points puntos',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'Magkaiba ang dalawang panig: $left ≠ $right';
  }

  @override
  String get saveError =>
      'Hindi ma-save sa cloud. Tingnan ang iyong koneksyon.';

  @override
  String get errEmptySide =>
      'Kailangan ng bawat panig ng = ng kahit isang numero.';

  @override
  String get errMissingOperator =>
      'May kulang na operator sa pagitan ng dalawang halaga (hindi puwedeng pagdugtungin ang mga numero).';

  @override
  String get errMissingOperand => 'May operator na walang pinag-oopera.';

  @override
  String errUnbalanced(String symbol) {
    return 'Walang kapares ang simbolong $symbol.';
  }

  @override
  String get errUnexpected => 'Hindi kumpleto ang ekspresyon.';

  @override
  String get errDivisionByZero => 'Paghahati sa zero.';

  @override
  String get errNonIntegerDivision =>
      'Sa antas na ito, dapat buong numero ang resulta ng paghahati.';

  @override
  String get errNegativeRoot =>
      'Walang tunay na square root ang negatibong numero.';

  @override
  String get errInvalidFactorial =>
      'Ang factorial ay para lang sa buong numero mula 0 hanggang 17.';

  @override
  String get errInvalidPower => 'Walang tunay na resulta ang power na ito.';

  @override
  String get errOverflow => 'Masyadong malaki ang resulta.';

  @override
  String errNotAllowed(String symbol) {
    return 'Hindi pinapayagan ang operator na $symbol sa antas na ito.';
  }

  @override
  String get skipDialogTitle => 'Nilaktawan ang plaka';

  @override
  String get skipSolutionIntro => 'Isang posibleng sagot ay:';

  @override
  String get continueLabel => 'Magpatuloy';

  @override
  String get close => 'Isara';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get loadingPlate => 'Bumubunot ng plaka…';

  @override
  String get loadingData => 'Naglo-load…';

  @override
  String get loadError => 'Hindi ma-load ang iyong data mula sa cloud.';

  @override
  String get retry => 'Subukang muli';

  @override
  String get allSolved => 'Nalutas mo na ang lahat ng plaka sa antas na ito!';

  @override
  String get scoreLabel => 'Puntos';

  @override
  String get solvedLabel => 'Nalutas';

  @override
  String get skippedLabel => 'Nilaktawan';

  @override
  String get progressTitle => 'Progreso';

  @override
  String get solvedPlatesTitle => 'Mga nalutas na plaka';

  @override
  String get noSolvedYet => 'Wala pang nalutas na plaka. Tara, maglaro!';

  @override
  String get rankingTitle => 'Ranggo';

  @override
  String get rankingEmpty => 'Wala pang iskor.';

  @override
  String get rankingYou => 'ikaw';

  @override
  String get anonymousPlayer => 'Manlalaro';

  @override
  String get refresh => 'I-refresh';

  @override
  String get settingsTitle => 'Mga setting';

  @override
  String get appearanceSection => 'Hitsura';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Maliwanag';

  @override
  String get themeDark => 'Madilim';

  @override
  String get fontSize => 'Laki ng font';

  @override
  String get fontFamily => 'Uri ng font';

  @override
  String get fontPreview => 'Silip: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'Kulay ng tema';

  @override
  String get customColor => 'Sariling kulay';

  @override
  String get presetThemes => 'Mga handang tema';

  @override
  String get presetOcean => 'Karagatan';

  @override
  String get presetForest => 'Gubat';

  @override
  String get presetSunset => 'Paglubog ng araw';

  @override
  String get presetLavender => 'Lavender';

  @override
  String get presetGraphite => 'Grapayt';

  @override
  String get soundSection => 'Tunog';

  @override
  String get soundEffects => 'Mga sound effect';

  @override
  String get soundEffectsSubtitle => 'Naka-off bilang default';

  @override
  String get languageSection => 'Wika';

  @override
  String get accountSection => 'Account';

  @override
  String signedInAs(String email) {
    return 'Naka-sign in bilang $email';
  }

  @override
  String get signOut => 'Mag-sign out';

  @override
  String get manageAccount => 'Pamahalaan ang account';

  @override
  String get chooseAvatar => 'Piliin ang iyong avatar';

  @override
  String avatarLabel(int number) {
    return 'Avatar $number';
  }

  @override
  String get avatarSaveFailed =>
      'Hindi ma-save sa cloud. Sa device na ito lang na-save ang avatar.';

  @override
  String get resetSettings => 'Ibalik ang default';

  @override
  String get helpTitle => 'Paano maglaro';

  @override
  String get helpGoalTitle => 'Layunin';

  @override
  String get helpGoal =>
      'May 4 na numero ang bawat plaka. Nang hindi binabago ang ayos nila, magsingit ng mga operator at ilagay ang = para makabuo ng tamang pagkakapantay. Halimbawa: sa 8131, √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'Pagbuo';

  @override
  String get helpHow =>
      'I-tap ang isang piraso sa hanay para ilagay ang cursor (ang may-kulay na guhit) sa panig na na-tap, saka i-tap ang operator sa keypad para isingit ito roon; umuusad ang cursor kaya puwede kang magsingit ng ilan nang sunod-sunod. Inaalis ng ⌫ Burahin ang operator sa kaliwa ng cursor at inaalis ng Linisin ang lahat. Puwede ka ring mag-drag: ilapag ang operator sa pagitan ng dalawang piraso, i-drag ang = para ilipat ito, o i-drag palabas ng hanay ang operator para alisin ito.';

  @override
  String get helpScaleTitle => 'Ang timbangan';

  @override
  String get helpScale =>
      'Ipinapakita ng timbangan ang halaga ng bawat panig. Kapag pantay ito, tama ang pagkakapantay: i-tap ang Suriin para makapuntos.';

  @override
  String get helpRulesTitle => 'Mga patakaran';

  @override
  String get helpRules =>
      'Hindi puwedeng pagdugtungin ang mga numero (hindi nagiging 12 ang 1 at 2) at dapat gamitin lahat. Ang antas na Madali lang ang tumatanggap ng paghahating hindi buong numero ang resulta.';

  @override
  String get helpOrderTitle => 'Pagkakasunod ng operasyon';

  @override
  String get helpOrder =>
      'Nauuna ang * at / bago ang + at −. Ang √, ∛ at − sa harap ng numero ay para lang sa numero (o panaklong) na kasunod nito: −3**2 = (−3)**2 = 9 at √9! = (√9)! = 6. Ang ! ay para lang sa numero (o panaklong) na nauna rito: 2*3! = 2*(3!) = 12. Gumamit ng panaklong para baguhin ang ayos: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'Paglaktaw';

  @override
  String get helpSkip =>
      'Masyadong mahirap ang plaka? I-tap ang Laktawan para makita ang isang posibleng sagot at makakuha ng ibang plaka. Hindi na bumabalik ang mga plakang nalutas mo na.';

  @override
  String get helpLevelsTitle => 'Mga antas';

  @override
  String get helpKeyboardTitle => 'Keyboard';

  @override
  String get helpKeyboard =>
      'Sa computer, i-type ang mga operator: + - * (o x) / ( ) ! ^ (power) | (absolute value), r (√), c (∛), [ ] (floor) at kulot na panaklong (ceiling). Binubura ng Backspace, ginagalaw ng mga arrow key ang cursor at sinusuri ng Enter ang ekwasyon (at lilipat sa susunod na plaka pagkatapos ng tamang sagot).';

  @override
  String get opSqrt => 'square root';

  @override
  String get opCbrt => 'cube root';

  @override
  String get opFact => 'factorial';

  @override
  String get opPow => 'power';

  @override
  String get opAbs => 'absolute value';

  @override
  String get opFloor => 'floor';

  @override
  String get opCeil => 'ceiling';

  @override
  String get modeLabel => 'Mode ng laro';

  @override
  String get modeRandom => 'Random';

  @override
  String get modeSpecific => 'Pinili';

  @override
  String get modeAdventure => 'Adbentura';

  @override
  String get correctRepeated =>
      'Tama! Nalutas mo na dati ang plakang ito, kaya walang puntos.';

  @override
  String get specificTitle => 'Pumili ng plaka';

  @override
  String get specificPrompt =>
      'I-type ang 4 na numero ng plakang gusto mong lutasin.';

  @override
  String get specificField => 'Mga numero ng plaka';

  @override
  String get specificPlay => 'Maglaro';

  @override
  String get specificInvalid => 'Mag-type ng eksaktong 4 na numero.';

  @override
  String specificUnsolvable(String level) {
    return 'Walang sagot ang plakang ito sa antas na $level. Subukan ang ibang antas o ibang plaka.';
  }

  @override
  String get specificAlreadySolved =>
      'Nalutas mo na ang plakang ito: puwede mo itong laruin muli, pero walang puntos.';

  @override
  String get changePlate => 'Palitan ang plaka';

  @override
  String get moneyLabel => 'Barya';

  @override
  String get adventureSolvedLabel => 'Plaka';

  @override
  String get adventurePotLabel => 'Premyo';

  @override
  String get adventureIntroTitle => 'Mode na pakikipagsapalaran';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'Magsisimula ka sa $money barya at + − × ÷ at panaklong lang. Bawat tamang sagot ay may baryang gantimpala, at mas mabilis ka, mas malaki ang premyo. Ang maling pagsuri ay $penalty at ang paglaktaw ay $skip. Bumili ng mga abanteng operator para gumaan. Kapag naubos ang barya mo, tapos na ang pakikipagsapalaran.';
  }

  @override
  String get adventureStart => 'Simulan ang pakikipagsapalaran';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rekord: $count plaka',
      one: 'Rekord: $count plaka',
      zero: 'Rekord: walang plaka',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: naka-lock, $price barya';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return 'Bilhin ang $symbol?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'Nagkakahalaga ito ng $price barya at bukas ito hanggang matapos ang pakikipagsapalarang ito. May $money ka.';
  }

  @override
  String get adventureBuy => 'Bilhin';

  @override
  String adventureCantAfford(int missing) {
    return 'Kulang ang barya: kulang pa ng $missing.';
  }

  @override
  String rewardMessage(int coins) {
    return 'Tama! +$coins barya';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins barya';
  }

  @override
  String adventureSkip(int cost) {
    return 'Laktawan (−$cost)';
  }

  @override
  String get adventureGiveUp => 'Sumuko';

  @override
  String get adventureGiveUpTitle => 'Isuko ang pakikipagsapalaran?';

  @override
  String get adventureGiveUpBody =>
      'Matatapos na ngayon ang pakikipagsapalaran; mabibilang sa rekord mo ang mga nalutas mong plaka.';

  @override
  String get adventureOverTitle => 'Tapos na ang pakikipagsapalaran';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nakalutas ka ng $count plaka.',
      one: 'Nakalutas ka ng $count plaka.',
      zero: 'Walang nalutas na plaka.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'Bagong rekord!';

  @override
  String get adventureRestart => 'Bagong pakikipagsapalaran';

  @override
  String get statAdventureBest => 'Rekord sa pakikipagsapalaran';

  @override
  String get helpModesTitle => 'Mga mode';

  @override
  String get helpModes =>
      'Random: binubunot ang mga plaka mula sa hindi mo pa nalulutas. Pinili: ita-type mo ang plakang gusto mong lutasin. Pakikipagsapalaran: magsimula sa barya at mga pangunahing operator, kumita ng barya sa paglutas, mawalan nito sa mali o paglaktaw, at bumili ng mga abanteng operator; kapag naubos ang barya, tapos na ang laro.';

  @override
  String get difficultyLabel => 'Hirap ng plaka';

  @override
  String get difficultyShort => 'Plaka';

  @override
  String get difficultyAny => 'Kahit ano';

  @override
  String get difficultyEasy => 'Madali';

  @override
  String get difficultyIntermediate => 'Katamtaman';

  @override
  String get difficultyHard => 'Mahirap';

  @override
  String get difficultyVeryHard => 'Napakahirap';

  @override
  String get difficultyHardest => 'Sukdulan';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: '+$bonus na bonus',
      zero: 'walang bonus',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'Wala nang plaka na may hirap na $difficulty at may sagot sa antas na $level. Pumili ng ibang hirap o antas.';
  }

  @override
  String get helpDifficultyTitle => 'Hirap ng plaka';

  @override
  String get helpDifficulty =>
      'Bukod sa antas, na nagtatakda ng mga operator na puwedeng gamitin, may hirap ang bawat plaka ayon sa kung gaano kahirap humanap ng sagot: madali, katamtaman, mahirap, napakahirap, o sukdulan. Ipinapakita ng tsapa sa tabi ng plaka ang hirap nito, at sa random na mode ay mapipili mo ang hirap ng mga plakang lalabas. May dagdag na puntos ang mas mahihirap: +1 katamtaman, +2 mahirap, +3 napakahirap, at +5 sukdulan.';
}
