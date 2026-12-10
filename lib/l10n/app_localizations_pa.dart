// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline => 'نمبر پلیٹ دے چار ہندسیاں نال اک سہی برابری بناؤ۔';

  @override
  String get groupMembersTitle => 'گروپ دے رکن';

  @override
  String get languageLabel => 'زبان';

  @override
  String get navGame => 'کھیڈ';

  @override
  String get navProgress => 'ترقی';

  @override
  String get navHelp => 'مدد';

  @override
  String get navSettings => 'سیٹنگاں';

  @override
  String get levelLabel => 'پدھر';

  @override
  String get levelEasy => 'سوکھا';

  @override
  String get levelIntermediate => 'وچکارلا';

  @override
  String get levelAdvanced => 'اگیرا';

  @override
  String get levelHard => 'اوکھا';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'ہر پلیٹ دے $points نمبر',
      one: 'ہر پلیٹ دا $points نمبر',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'برازیل';

  @override
  String get leftSide => 'کھبا پاسا';

  @override
  String get rightSide => 'سجا پاسا';

  @override
  String get formulaLabel => 'فارمولا';

  @override
  String get operatorsLabel => 'آپریٹر';

  @override
  String get editHint =>
      'کرسر رکھن لئی ٹکڑیاں دے وچکار ٹیپ کرو، فیر آپریٹر اُتے ٹیپ کر کے اوہنوں اوتھے پاؤ (یا آپریٹر نوں قطار تیکر کھچو)۔';

  @override
  String get verify => 'جانچو';

  @override
  String get skip => 'چھڈو';

  @override
  String get nextPlate => 'اگلی پلیٹ';

  @override
  String get clear => 'سب صاف کرو';

  @override
  String get deleteOperator => 'مٹاؤ';

  @override
  String get moveLeft => 'کھبے ول کرو';

  @override
  String get moveRight => 'سجے ول کرو';

  @override
  String get removeOperator => 'کی پیڈ وچ واپس رکھو';

  @override
  String get soundOn => 'آواز چالو';

  @override
  String get soundOff => 'آواز بند';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'ٹھیک! +$points نمبر',
      one: 'ٹھیک! +$points نمبر',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'دوویں پاسے وکھرے نیں: $left ≠ $right';
  }

  @override
  String get saveError => 'کلاؤڈ وچ سانبھیا نئیں جا سکیا۔ اپنا کنکشن ویکھو۔';

  @override
  String get errEmptySide =>
      'برابر دے نشان دے ہر پاسے گھٹو گھٹ اک ہندسہ ہونا چاہیدا اے۔';

  @override
  String get errMissingOperator =>
      'دو قدراں دے وچکار آپریٹر نئیں (ہندسے جوڑے نئیں جا سکدے)۔';

  @override
  String get errMissingOperand => 'اک آپریٹر اے جیہدے کول کم کرن لئی کجھ نئیں۔';

  @override
  String errUnbalanced(String symbol) {
    return 'نشان $symbol دا جوڑا نئیں۔';
  }

  @override
  String get errUnexpected => 'اظہار ادھورا اے۔';

  @override
  String get errDivisionByZero => 'صفر نال ونڈ۔';

  @override
  String get errNonIntegerDivision =>
      'ایس پدھر تے ونڈ دا نتیجہ پورا عدد ہونا چاہیدا اے۔';

  @override
  String get errNegativeRoot => 'منفی عدد دا کوئی اصلی جذر نئیں ہوندا۔';

  @override
  String get errInvalidFactorial =>
      'فیکٹوریل صرف 0 توں 17 تیکر دے پورے عدداں لئی اے۔';

  @override
  String get errInvalidPower => 'ایس طاقت دا کوئی اصلی نتیجہ نئیں۔';

  @override
  String get errOverflow => 'نتیجہ بہت وڈا اے۔';

  @override
  String errNotAllowed(String symbol) {
    return 'ایس پدھر تے آپریٹر $symbol دی اجازت نئیں۔';
  }

  @override
  String get skipDialogTitle => 'پلیٹ چھڈ دتی گئی';

  @override
  String get skipSolutionIntro => 'اک ممکن حل ایہہ سی:';

  @override
  String get continueLabel => 'جاری رکھو';

  @override
  String get close => 'بند کرو';

  @override
  String get cancel => 'رد کرو';

  @override
  String get loadingPlate => 'پلیٹ کڈھی جا رہی اے…';

  @override
  String get loadingData => 'لوڈ ہو رہیا اے…';

  @override
  String get loadError => 'تہاڈا ڈیٹا کلاؤڈ توں لوڈ نئیں ہو سکیا۔';

  @override
  String get retry => 'فیر کوشش کرو';

  @override
  String get allSolved => 'تسیں ایس پدھر دیاں ساریاں پلیٹاں حل کر لئیاں!';

  @override
  String get scoreLabel => 'نمبر';

  @override
  String get solvedLabel => 'حل کیتیاں';

  @override
  String get skippedLabel => 'چھڈیاں';

  @override
  String get progressTitle => 'ترقی';

  @override
  String get solvedPlatesTitle => 'حل کیتیاں پلیٹاں';

  @override
  String get noSolvedYet => 'اجے کوئی پلیٹ حل نئیں ہوئی۔ چلو کھیڈو!';

  @override
  String get rankingTitle => 'درجہ بندی';

  @override
  String get rankingEmpty => 'اجے کوئی سکور نئیں۔';

  @override
  String get rankingYou => 'تسیں';

  @override
  String get anonymousPlayer => 'کھڈاری';

  @override
  String get refresh => 'تازہ کرو';

  @override
  String get settingsTitle => 'سیٹنگاں';

  @override
  String get appearanceSection => 'شکل';

  @override
  String get themeMode => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'چانن';

  @override
  String get themeDark => 'ہنیرا';

  @override
  String get fontSize => 'فونٹ دا سائز';

  @override
  String get fontFamily => 'فونٹ';

  @override
  String get fontPreview => 'جھلک: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'تھیم دا رنگ';

  @override
  String get customColor => 'اپنا رنگ';

  @override
  String get presetThemes => 'تیار تھیماں';

  @override
  String get presetOcean => 'سمندر';

  @override
  String get presetForest => 'جنگل';

  @override
  String get presetSunset => 'سورج ڈبنا';

  @override
  String get presetLavender => 'لیونڈر';

  @override
  String get presetGraphite => 'گریفائٹ';

  @override
  String get soundSection => 'آواز';

  @override
  String get soundEffects => 'آواز دے اثر';

  @override
  String get soundEffectsSubtitle => 'شروع توں بند';

  @override
  String get languageSection => 'زبان';

  @override
  String get accountSection => 'کھاتہ';

  @override
  String signedInAs(String email) {
    return '$email نال سائن ان';
  }

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get manageAccount => 'کھاتہ سنبھالو';

  @override
  String get chooseAvatar => 'اپنا اوتار چنو';

  @override
  String avatarLabel(int number) {
    return 'اوتار $number';
  }

  @override
  String get avatarSaveFailed =>
      'کلاؤڈ وچ سانبھیا نئیں جا سکیا۔ اوتار صرف ایس جنتر تے سانبھیا گیا۔';

  @override
  String get resetSettings => 'پہلی سیٹنگ واپس لیاؤ';

  @override
  String get helpTitle => 'کھیڈن دا طریقہ';

  @override
  String get helpGoalTitle => 'مقصد';

  @override
  String get helpGoal =>
      'ہر پلیٹ وچ 4 ہندسے ہوندے نیں۔ اوہناں دی ترتیب بدلے بغیر آپریٹر پاؤ تے = دا نشان رکھ کے سہی برابری بناؤ۔ مثال: 8131 نال ‎√(8 + 1) = 3 ** 1۔';

  @override
  String get helpHowTitle => 'بنانا';

  @override
  String get helpHow =>
      'قطار دے کسے ٹکڑے تے ٹیپ کرو تاں جے کرسر (رنگلی لکیر) اوسے پاسے آ جاوے، فیر کی پیڈ تے آپریٹر ٹیپ کر کے اوہنوں اوتھے پاؤ؛ کرسر اگے ودھدا اے ایس لئی تسیں کئی آپریٹر لگاتار پا سکدے او۔ ⌫ مٹاؤ کرسر دے کھبے والا آپریٹر ہٹاندا اے تے سب صاف کرو سارے ہٹا دیندا اے۔ تسیں کھچ وی سکدے او: آپریٹر نوں دو ٹکڑیاں دے وچکار چھڈو، = نوں کھچ کے ہلاؤ، یا آپریٹر نوں قطار توں باہر کھچ کے ہٹاؤ۔';

  @override
  String get helpScaleTitle => 'تکڑی';

  @override
  String get helpScale =>
      'تکڑی ہر پاسے دی قدر وکھاندی اے۔ جدوں برابر ہووے تاں برابری سہی اے: نمبر لین لئی جانچو تے ٹیپ کرو۔';

  @override
  String get helpRulesTitle => 'اصول';

  @override
  String get helpRules =>
      'ہندسے جوڑے نئیں جا سکدے (1 تے 2 رل کے 12 نئیں بندے) تے سارے ورتنے لازمی نیں۔ صرف سوکھے پدھر تے ادھورے نتیجے والی ونڈ دی اجازت اے۔';

  @override
  String get helpOrderTitle => 'عمل دی ترتیب';

  @override
  String get helpOrder =>
      '* تے / پہلاں، + تے − بعد وچ ہوندے نیں۔ عدد توں پہلاں لگا √، ∛ یا − صرف اوہدے فوراً بعد والے عدد (یا قوسین) تے لاگو ہوندا اے: ‎−3**2 = (−3)**2 = 9 تے ‎√9! = (√9)! = 6۔ ! صرف فوراً پہلاں والے عدد (یا قوسین) تے لاگو ہوندا اے: ‎2*3! = 2*(3!) = 12۔ ترتیب بدلن لئی قوسین ورتو: ‎−(3**2) = −9۔';

  @override
  String get helpSkipTitle => 'چھڈنا';

  @override
  String get helpSkip =>
      'پلیٹ بہت اوکھی اے؟ چھڈو تے ٹیپ کرو، اک ممکن حل ویکھو تے ہور پلیٹ لوو۔ حل کیتیاں پلیٹاں فیر نئیں آؤندیاں۔';

  @override
  String get helpLevelsTitle => 'پدھر';

  @override
  String get helpKeyboardTitle => 'کی بورڈ';

  @override
  String get helpKeyboard =>
      'کمپیوٹر تے آپریٹر ٹائپ کرو: + - * (یا x) / ( ) ! ^ (طاقت) | (مطلق قدر)، r (√)، c (∛)، [ ] (تھلے ول گول) تے گھنگھریالے قوسین (اتے ول گول)۔ Backspace مٹاندا اے، تیر والیاں کیاں کرسر ہلاندیاں نیں تے Enter برابری جانچدا اے (تے سہی جواب توں بعد اگلی پلیٹ تے جاندا اے)۔';

  @override
  String get opSqrt => 'جذر';

  @override
  String get opCbrt => 'مکعب جذر';

  @override
  String get opFact => 'فیکٹوریل';

  @override
  String get opPow => 'طاقت';

  @override
  String get opAbs => 'مطلق قدر';

  @override
  String get opFloor => 'تھلے ول گول';

  @override
  String get opCeil => 'اتے ول گول';

  @override
  String get modeLabel => 'کھیڈ دا موڈ';

  @override
  String get modeRandom => 'بے ترتیب';

  @override
  String get modeSpecific => 'چنی ہوئی';

  @override
  String get modeAdventure => 'مہم';

  @override
  String get correctRepeated =>
      'ٹھیک! تسیں ایہہ پلیٹ پہلاں حل کر چکے او، ایس لئی کوئی نمبر نئیں۔';

  @override
  String get specificTitle => 'پلیٹ چنو';

  @override
  String get specificPrompt => 'جیہڑی پلیٹ حل کرنی اے اوہدے 4 ہندسے ٹائپ کرو۔';

  @override
  String get specificField => 'پلیٹ دے ہندسے';

  @override
  String get specificPlay => 'کھیڈو';

  @override
  String get specificInvalid => 'پورے 4 ہندسے ٹائپ کرو۔';

  @override
  String specificUnsolvable(String level) {
    return 'ایس پلیٹ دا $level پدھر تے کوئی حل نئیں۔ کوئی ہور پدھر یا پلیٹ ازماؤ۔';
  }

  @override
  String get specificAlreadySolved =>
      'تسیں ایہہ پلیٹ پہلاں حل کر چکے او: فیر کھیڈ سکدے او پر نمبر نئیں ملن گے۔';

  @override
  String get changePlate => 'پلیٹ بدلو';

  @override
  String get moneyLabel => 'سکے';

  @override
  String get adventureSolvedLabel => 'پلیٹاں';

  @override
  String get adventurePotLabel => 'انعام';

  @override
  String get adventureIntroTitle => 'مہم موڈ';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'تسیں $money سکیاں تے صرف + − × ÷ تے قوسین نال شروع کردے او۔ ہر سہی جواب تے سکے ملدے نیں، تے جنا چھیتی، اونا وڈا انعام۔ غلط جانچ دی قیمت $penalty تے چھڈن دی $skip اے۔ سوکھ لئی اگیرے آپریٹر خریدو۔ سکے مک گئے تاں مہم مک گئی۔';
  }

  @override
  String get adventureStart => 'مہم شروع کرو';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سب توں ودھیا: $count پلیٹاں',
      one: 'سب توں ودھیا: $count پلیٹ',
      zero: 'سب توں ودھیا: کوئی پلیٹ نئیں',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: بند، قیمت $price سکے';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '$symbol خریدو؟';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'قیمت $price سکے اے تے ایہہ ایس مہم دے انت تیکر کھلا رہوے گا۔ تہاڈے کول $money نیں۔';
  }

  @override
  String get adventureBuy => 'خریدو';

  @override
  String adventureCantAfford(int missing) {
    return 'سکے کافی نئیں: $missing گھٹ نیں۔';
  }

  @override
  String rewardMessage(int coins) {
    return 'ٹھیک! +$coins سکے';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins سکے';
  }

  @override
  String adventureSkip(int cost) {
    return 'چھڈو (−$cost)';
  }

  @override
  String get adventureGiveUp => 'ہار منو';

  @override
  String get adventureGiveUpTitle => 'مہم چھڈ دیو؟';

  @override
  String get adventureGiveUpBody =>
      'مہم ہنے مک جاوے گی؛ حل کیتیاں پلیٹاں تہاڈے ودھیا ریکارڈ وچ گنیاں جان گیاں۔';

  @override
  String get adventureOverTitle => 'مہم مک گئی';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تسیں $count پلیٹاں حل کیتیاں۔',
      one: 'تسیں $count پلیٹ حل کیتی۔',
      zero: 'کوئی پلیٹ حل نئیں ہوئی۔',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'نواں ریکارڈ!';

  @override
  String get adventureRestart => 'نویں مہم';

  @override
  String get statAdventureBest => 'مہم دا ودھیا ریکارڈ';

  @override
  String get helpModesTitle => 'موڈ';

  @override
  String get helpModes =>
      'بے ترتیب: پلیٹاں اوہناں وچوں کڈھیاں جاندیاں نیں جیہڑیاں تسیں اجے حل نئیں کیتیاں۔ چنی ہوئی: تسیں اوہ پلیٹ ٹائپ کردے او جیہڑی حل کرنی اے۔ مہم: سکیاں تے بنیادی آپریٹراں نال شروع کرو، حل کر کے سکے کماؤ، غلطی یا چھڈن تے گواؤ تے اگیرے آپریٹر خریدو؛ سکے مک گئے تاں کھیڈ مک گئی۔';

  @override
  String get difficultyLabel => 'پلیٹ دی اوکھیائی';

  @override
  String get difficultyShort => 'پلیٹ';

  @override
  String get difficultyAny => 'کوئی وی';

  @override
  String get difficultyEasy => 'سوکھی';

  @override
  String get difficultyIntermediate => 'درمیانی';

  @override
  String get difficultyHard => 'اوکھی';

  @override
  String get difficultyVeryHard => 'بہت اوکھی';

  @override
  String get difficultyHardest => 'انتہائی';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'بونس +$bonus',
      zero: 'کوئی بونس نئیں',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'پدھر $level تے حل والیاں $difficulty اوکھیائی دیاں ہور پلیٹاں نئیں ہیگیاں۔ کوئی ہور اوکھیائی یا پدھر چنو۔';
  }

  @override
  String get helpDifficultyTitle => 'پلیٹ دی اوکھیائی';

  @override
  String get helpDifficulty =>
      'پدھر توں علاوہ، جیہڑا ورتے جا سکن والے آپریٹر طے کردا اے، ہر پلیٹ دی اک اوکھیائی ہوندی اے کہ اوہدا حل لبھنا کنا اوکھا اے: سوکھی، درمیانی، اوکھی، بہت اوکھی یا انتہائی۔ پلیٹ دے نال والا نشان اوہدی اوکھیائی وکھاندا اے، تے بے ترتیب موڈ وچ تسیں آن والیاں پلیٹاں دی اوکھیائی چن سکدے او۔ ودھ اوکھیاں پلیٹاں تے وادھو نمبر ملدے نیں: درمیانی +1، اوکھی +2، بہت اوکھی +3 تے انتہائی +5۔';
}
