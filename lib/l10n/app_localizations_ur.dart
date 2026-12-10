// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'نمبر پلیٹ کے چار ہندسوں سے ایک درست مساوات بنائیں۔';

  @override
  String get groupMembersTitle => 'گروپ کے ارکان';

  @override
  String get languageLabel => 'زبان';

  @override
  String get navGame => 'کھیل';

  @override
  String get navProgress => 'پیش رفت';

  @override
  String get navHelp => 'مدد';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get levelLabel => 'سطح';

  @override
  String get levelEasy => 'آسان';

  @override
  String get levelIntermediate => 'درمیانی';

  @override
  String get levelAdvanced => 'اعلیٰ';

  @override
  String get levelHard => 'مشکل';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'فی پلیٹ $points پوائنٹس',
      one: 'فی پلیٹ $points پوائنٹ',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'برازیل';

  @override
  String get leftSide => 'بایاں حصہ';

  @override
  String get rightSide => 'دایاں حصہ';

  @override
  String get formulaLabel => 'فارمولا';

  @override
  String get operatorsLabel => 'آپریٹرز';

  @override
  String get editHint =>
      'کرسر رکھنے کے لیے ٹکڑوں کے درمیان ٹیپ کریں، پھر آپریٹر پر ٹیپ کر کے اسے وہاں داخل کریں (یا آپریٹر کو قطار تک گھسیٹیں)۔';

  @override
  String get verify => 'جانچیں';

  @override
  String get skip => 'چھوڑیں';

  @override
  String get nextPlate => 'اگلی پلیٹ';

  @override
  String get clear => 'سب صاف کریں';

  @override
  String get deleteOperator => 'مٹائیں';

  @override
  String get moveLeft => 'بائیں منتقل کریں';

  @override
  String get moveRight => 'دائیں منتقل کریں';

  @override
  String get removeOperator => 'کی پیڈ میں واپس رکھیں';

  @override
  String get soundOn => 'آواز آن';

  @override
  String get soundOff => 'آواز آف';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'درست! +$points پوائنٹس',
      one: 'درست! +$points پوائنٹ',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'دونوں حصے مختلف ہیں: $left ≠ $right';
  }

  @override
  String get saveError => 'کلاؤڈ میں محفوظ نہیں ہو سکا۔ اپنا کنکشن چیک کریں۔';

  @override
  String get errEmptySide =>
      'برابر کے نشان کے ہر طرف کم از کم ایک ہندسہ ہونا چاہیے۔';

  @override
  String get errMissingOperator =>
      'دو قدروں کے درمیان آپریٹر نہیں ہے (ہندسے جوڑے نہیں جا سکتے)۔';

  @override
  String get errMissingOperand =>
      'ایک آپریٹر ہے جس کے پاس عمل کرنے کو کچھ نہیں۔';

  @override
  String errUnbalanced(String symbol) {
    return 'علامت $symbol کا جوڑا موجود نہیں۔';
  }

  @override
  String get errUnexpected => 'اظہار نامکمل ہے۔';

  @override
  String get errDivisionByZero => 'صفر سے تقسیم۔';

  @override
  String get errNonIntegerDivision =>
      'اس سطح پر تقسیم کا نتیجہ مکمل عدد ہونا چاہیے۔';

  @override
  String get errNegativeRoot => 'منفی عدد کا کوئی حقیقی جذر نہیں ہوتا۔';

  @override
  String get errInvalidFactorial =>
      'فیکٹوریل صرف 0 سے 17 تک کے مکمل اعداد کے لیے ہے۔';

  @override
  String get errInvalidPower => 'اس طاقت کا کوئی حقیقی نتیجہ نہیں۔';

  @override
  String get errOverflow => 'نتیجہ بہت بڑا ہے۔';

  @override
  String errNotAllowed(String symbol) {
    return 'اس سطح پر آپریٹر $symbol کی اجازت نہیں۔';
  }

  @override
  String get skipDialogTitle => 'پلیٹ چھوڑ دی گئی';

  @override
  String get skipSolutionIntro => 'ایک ممکنہ حل یہ تھا:';

  @override
  String get continueLabel => 'جاری رکھیں';

  @override
  String get close => 'بند کریں';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get loadingPlate => 'پلیٹ نکالی جا رہی ہے…';

  @override
  String get loadingData => 'لوڈ ہو رہا ہے…';

  @override
  String get loadError => 'آپ کا ڈیٹا کلاؤڈ سے لوڈ نہیں ہو سکا۔';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get allSolved => 'آپ نے اس سطح کی تمام پلیٹیں حل کر لیں!';

  @override
  String get scoreLabel => 'پوائنٹس';

  @override
  String get solvedLabel => 'حل شدہ';

  @override
  String get skippedLabel => 'چھوڑی گئیں';

  @override
  String get progressTitle => 'پیش رفت';

  @override
  String get solvedPlatesTitle => 'حل شدہ پلیٹیں';

  @override
  String get noSolvedYet => 'ابھی کوئی پلیٹ حل نہیں ہوئی۔ چلیں کھیلیں!';

  @override
  String get rankingTitle => 'درجہ بندی';

  @override
  String get rankingEmpty => 'ابھی کوئی اسکور نہیں۔';

  @override
  String get rankingYou => 'آپ';

  @override
  String get anonymousPlayer => 'کھلاڑی';

  @override
  String get refresh => 'تازہ کریں';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get appearanceSection => 'ظاہری شکل';

  @override
  String get themeMode => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get fontSize => 'فونٹ کا سائز';

  @override
  String get fontFamily => 'فونٹ';

  @override
  String get fontPreview => 'پیش نظارہ: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'تھیم کا رنگ';

  @override
  String get customColor => 'اپنی پسند کا رنگ';

  @override
  String get presetThemes => 'تیار تھیمز';

  @override
  String get presetOcean => 'سمندر';

  @override
  String get presetForest => 'جنگل';

  @override
  String get presetSunset => 'غروبِ آفتاب';

  @override
  String get presetLavender => 'لیونڈر';

  @override
  String get presetGraphite => 'گریفائٹ';

  @override
  String get soundSection => 'آواز';

  @override
  String get soundEffects => 'صوتی اثرات';

  @override
  String get soundEffectsSubtitle => 'پہلے سے بند';

  @override
  String get languageSection => 'زبان';

  @override
  String get accountSection => 'اکاؤنٹ';

  @override
  String signedInAs(String email) {
    return 'بطور $email سائن ان';
  }

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get manageAccount => 'اکاؤنٹ کا انتظام';

  @override
  String get chooseAvatar => 'اپنا اوتار منتخب کریں';

  @override
  String avatarLabel(int number) {
    return 'اوتار $number';
  }

  @override
  String get avatarSaveFailed =>
      'کلاؤڈ میں محفوظ نہیں ہو سکا۔ اوتار صرف اس آلے پر محفوظ ہوا۔';

  @override
  String get resetSettings => 'ڈیفالٹ بحال کریں';

  @override
  String get helpTitle => 'کھیلنے کا طریقہ';

  @override
  String get helpGoalTitle => 'مقصد';

  @override
  String get helpGoal =>
      'ہر پلیٹ میں 4 ہندسے ہوتے ہیں۔ ان کی ترتیب بدلے بغیر آپریٹر داخل کریں اور = کا نشان رکھ کر درست مساوات بنائیں۔ مثال: 8131 کے ساتھ ‎√(8 + 1) = 3 ** 1۔';

  @override
  String get helpHowTitle => 'بنانا';

  @override
  String get helpHow =>
      'قطار کے کسی ٹکڑے پر ٹیپ کریں تاکہ کرسر (رنگین لکیر) اسی طرف آ جائے، پھر کی پیڈ پر آپریٹر ٹیپ کر کے اسے وہاں داخل کریں؛ کرسر آگے بڑھتا ہے اس لیے آپ کئی آپریٹر لگاتار ڈال سکتے ہیں۔ ⌫ مٹائیں کرسر کے بائیں والا آپریٹر ہٹاتا ہے اور سب صاف کریں سب ہٹا دیتا ہے۔ آپ گھسیٹ بھی سکتے ہیں: آپریٹر کو دو ٹکڑوں کے درمیان چھوڑیں، = کو گھسیٹ کر منتقل کریں، یا آپریٹر کو قطار سے باہر گھسیٹ کر ہٹائیں۔';

  @override
  String get helpScaleTitle => 'ترازو';

  @override
  String get helpScale =>
      'ترازو ہر حصے کی قدر دکھاتا ہے۔ جب یہ برابر ہو تو مساوات درست ہے: پوائنٹس کے لیے جانچیں پر ٹیپ کریں۔';

  @override
  String get helpRulesTitle => 'قواعد';

  @override
  String get helpRules =>
      'ہندسے جوڑے نہیں جا سکتے (1 اور 2 مل کر 12 نہیں بنتے) اور سب کو استعمال کرنا ضروری ہے۔ صرف آسان سطح پر غیر مکمل نتیجے والی تقسیم کی اجازت ہے۔';

  @override
  String get helpOrderTitle => 'عمل کی ترتیب';

  @override
  String get helpOrder =>
      '* اور / پہلے، + اور − بعد میں ہوتے ہیں۔ عدد سے پہلے لگا √، ∛ یا − صرف فوراً بعد والے عدد (یا قوسین) پر لاگو ہوتا ہے: ‎−3**2 = (−3)**2 = 9 اور ‎√9! = (√9)! = 6۔ ! صرف فوراً پہلے والے عدد (یا قوسین) پر لاگو ہوتا ہے: ‎2*3! = 2*(3!) = 12۔ ترتیب بدلنے کے لیے قوسین استعمال کریں: ‎−(3**2) = −9۔';

  @override
  String get helpSkipTitle => 'چھوڑنا';

  @override
  String get helpSkip =>
      'پلیٹ بہت مشکل ہے؟ چھوڑیں پر ٹیپ کریں تاکہ ممکنہ حل دیکھیں اور دوسری پلیٹ لیں۔ حل شدہ پلیٹیں دوبارہ نہیں آتیں۔';

  @override
  String get helpLevelsTitle => 'سطحیں';

  @override
  String get helpKeyboardTitle => 'کی بورڈ';

  @override
  String get helpKeyboard =>
      'کمپیوٹر پر آپریٹر ٹائپ کریں: + - * (یا x) / ( ) ! ^ (طاقت) | (مطلق قدر)، r (√)، c (∛)، [ ] (نیچے کی طرف گول) اور گھنگریالے قوسین (اوپر کی طرف گول)۔ Backspace مٹاتا ہے، تیر والی کیز کرسر ہلاتی ہیں اور Enter مساوات جانچتا ہے (اور درست جواب کے بعد اگلی پلیٹ پر جاتا ہے)۔';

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
  String get opFloor => 'نیچے کی طرف گول';

  @override
  String get opCeil => 'اوپر کی طرف گول';

  @override
  String get modeLabel => 'کھیل کا موڈ';

  @override
  String get modeRandom => 'بے ترتیب';

  @override
  String get modeSpecific => 'منتخب';

  @override
  String get modeAdventure => 'مہم';

  @override
  String get correctRepeated =>
      'درست! آپ یہ پلیٹ پہلے حل کر چکے ہیں، اس لیے کوئی پوائنٹ نہیں۔';

  @override
  String get specificTitle => 'پلیٹ منتخب کریں';

  @override
  String get specificPrompt => 'جس پلیٹ کو حل کرنا ہے اس کے 4 ہندسے ٹائپ کریں۔';

  @override
  String get specificField => 'پلیٹ کے ہندسے';

  @override
  String get specificPlay => 'کھیلیں';

  @override
  String get specificInvalid => 'بالکل 4 ہندسے ٹائپ کریں۔';

  @override
  String specificUnsolvable(String level) {
    return 'اس پلیٹ کا $level سطح پر کوئی حل نہیں۔ کوئی اور سطح یا پلیٹ آزمائیں۔';
  }

  @override
  String get specificAlreadySolved =>
      'آپ یہ پلیٹ پہلے حل کر چکے ہیں: دوبارہ کھیل سکتے ہیں مگر پوائنٹ نہیں ملیں گے۔';

  @override
  String get changePlate => 'پلیٹ بدلیں';

  @override
  String get moneyLabel => 'سکے';

  @override
  String get adventureSolvedLabel => 'پلیٹیں';

  @override
  String get adventurePotLabel => 'انعام';

  @override
  String get adventureIntroTitle => 'مہم موڈ';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'آپ $money سکوں اور صرف + − × ÷ اور قوسین کے ساتھ شروع کرتے ہیں۔ ہر درست جواب پر سکے ملتے ہیں، اور جتنا جلدی، اتنا بڑا انعام۔ غلط جانچ کی قیمت $penalty اور چھوڑنے کی $skip ہے۔ آسانی کے لیے اعلیٰ آپریٹر خریدیں۔ سکے ختم ہوئے تو مہم ختم۔';
  }

  @override
  String get adventureStart => 'مہم شروع کریں';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بہترین: $count پلیٹیں',
      one: 'بہترین: $count پلیٹ',
      zero: 'بہترین: کوئی پلیٹ نہیں',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: مقفل، قیمت $price سکے';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '$symbol خریدیں؟';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'قیمت $price سکے ہے اور یہ اس مہم کے آخر تک کھلا رہے گا۔ آپ کے پاس $money ہیں۔';
  }

  @override
  String get adventureBuy => 'خریدیں';

  @override
  String adventureCantAfford(int missing) {
    return 'سکے کافی نہیں: $missing کم ہیں۔';
  }

  @override
  String rewardMessage(int coins) {
    return 'درست! +$coins سکے';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins سکے';
  }

  @override
  String adventureSkip(int cost) {
    return 'چھوڑیں (−$cost)';
  }

  @override
  String get adventureGiveUp => 'ہار مانیں';

  @override
  String get adventureGiveUpTitle => 'مہم چھوڑ دیں؟';

  @override
  String get adventureGiveUpBody =>
      'مہم ابھی ختم ہو جائے گی؛ حل شدہ پلیٹیں آپ کے بہترین ریکارڈ میں شمار ہوں گی۔';

  @override
  String get adventureOverTitle => 'مہم ختم';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آپ نے $count پلیٹیں حل کیں۔',
      one: 'آپ نے $count پلیٹ حل کی۔',
      zero: 'کوئی پلیٹ حل نہیں ہوئی۔',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'نیا ریکارڈ!';

  @override
  String get adventureRestart => 'نئی مہم';

  @override
  String get statAdventureBest => 'مہم کا بہترین ریکارڈ';

  @override
  String get helpModesTitle => 'موڈز';

  @override
  String get helpModes =>
      'بے ترتیب: پلیٹیں ان میں سے نکالی جاتی ہیں جو آپ نے ابھی حل نہیں کیں۔ منتخب: آپ وہ پلیٹ ٹائپ کرتے ہیں جسے حل کرنا ہے۔ مہم: سکوں اور بنیادی آپریٹرز سے شروع کریں، حل کر کے سکے کمائیں، غلطی یا چھوڑنے پر کھوئیں اور اعلیٰ آپریٹر خریدیں؛ سکے ختم ہوئے تو کھیل ختم۔';

  @override
  String get difficultyLabel => 'پلیٹ کی مشکل';

  @override
  String get difficultyShort => 'پلیٹ';

  @override
  String get difficultyAny => 'کوئی بھی';

  @override
  String get difficultyEasy => 'آسان';

  @override
  String get difficultyIntermediate => 'درمیانی';

  @override
  String get difficultyHard => 'مشکل';

  @override
  String get difficultyVeryHard => 'بہت مشکل';

  @override
  String get difficultyHardest => 'انتہائی';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'بونس +$bonus',
      zero: 'کوئی بونس نہیں',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'سطح $level پر حل والی $difficulty مشکل کی مزید پلیٹیں نہیں ہیں۔ کوئی اور مشکل یا سطح چنیں۔';
  }

  @override
  String get helpDifficultyTitle => 'پلیٹ کی مشکل';

  @override
  String get helpDifficulty =>
      'سطح کے علاوہ، جو اجازت شدہ آپریٹرز طے کرتی ہے، ہر پلیٹ کی ایک مشکل ہوتی ہے کہ اس کا حل ڈھونڈنا کتنا مشکل ہے: آسان، درمیانی، مشکل، بہت مشکل یا انتہائی۔ پلیٹ کے ساتھ والا نشان اس کی مشکل دکھاتا ہے، اور بے ترتیب موڈ میں آپ آنے والی پلیٹوں کی مشکل چن سکتے ہیں۔ زیادہ مشکل پلیٹوں پر اضافی پوائنٹس ملتے ہیں: درمیانی +1، مشکل +2، بہت مشکل +3 اور انتہائی +5۔';
}
