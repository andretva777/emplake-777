// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'استخدم الأرقام الأربعة في لوحة السيارة لتكوين مساواة صحيحة.';

  @override
  String get groupMembersTitle => 'أعضاء المجموعة';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get navGame => 'اللعبة';

  @override
  String get navProgress => 'التقدّم';

  @override
  String get navHelp => 'المساعدة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get levelLabel => 'المستوى';

  @override
  String get levelEasy => 'سهل';

  @override
  String get levelIntermediate => 'متوسط';

  @override
  String get levelAdvanced => 'متقدّم';

  @override
  String get levelHard => 'صعب';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points نقطة لكل لوحة',
      few: '$points نقاط لكل لوحة',
      two: 'نقطتان لكل لوحة',
      one: 'نقطة واحدة لكل لوحة',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'البرازيل';

  @override
  String get leftSide => 'الطرف الأيسر';

  @override
  String get rightSide => 'الطرف الأيمن';

  @override
  String get formulaLabel => 'الصيغة';

  @override
  String get operatorsLabel => 'العمليات';

  @override
  String get editHint =>
      'المس ما بين القطع لوضع المؤشر، ثم المس عملية لإدراجها هناك (أو اسحب العملية إلى السطر).';

  @override
  String get verify => 'تحقّق';

  @override
  String get skip => 'تخطٍّ';

  @override
  String get nextPlate => 'اللوحة التالية';

  @override
  String get clear => 'مسح الكل';

  @override
  String get deleteOperator => 'حذف';

  @override
  String get moveLeft => 'تحريك لليسار';

  @override
  String get moveRight => 'تحريك لليمين';

  @override
  String get removeOperator => 'إعادة إلى لوحة المفاتيح';

  @override
  String get soundOn => 'الصوت مُفعّل';

  @override
  String get soundOff => 'الصوت مُتوقّف';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'صحيح! +$points نقاط',
      one: 'صحيح! +$points نقطة',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'الطرفان مختلفان: $left ≠ $right';
  }

  @override
  String get saveError => 'تعذّر الحفظ في السحابة. تحقّق من اتصالك.';

  @override
  String get errEmptySide =>
      'يحتاج كل طرف من علامة المساواة إلى رقم واحد على الأقل.';

  @override
  String get errMissingOperator =>
      'توجد عملية ناقصة بين قيمتين (لا يمكن دمج الأرقام).';

  @override
  String get errMissingOperand => 'توجد عملية بلا شيء تعمل عليه.';

  @override
  String errUnbalanced(String symbol) {
    return 'الرمز $symbol ينقصه نظيره.';
  }

  @override
  String get errUnexpected => 'التعبير غير مكتمل.';

  @override
  String get errDivisionByZero => 'قسمة على صفر.';

  @override
  String get errNonIntegerDivision =>
      'في هذا المستوى يجب أن يكون ناتج القسمة عددًا صحيحًا.';

  @override
  String get errNegativeRoot => 'لا يوجد جذر تربيعي حقيقي لعدد سالب.';

  @override
  String get errInvalidFactorial =>
      'المضروب متاح فقط للأعداد الصحيحة من 0 إلى 17.';

  @override
  String get errInvalidPower => 'هذه القوة ليس لها ناتج حقيقي.';

  @override
  String get errOverflow => 'الناتج كبير جدًا.';

  @override
  String errNotAllowed(String symbol) {
    return 'العملية $symbol غير مسموح بها في هذا المستوى.';
  }

  @override
  String get skipDialogTitle => 'تم تخطي اللوحة';

  @override
  String get skipSolutionIntro => 'أحد الحلول الممكنة:';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get close => 'إغلاق';

  @override
  String get cancel => 'إلغاء';

  @override
  String get loadingPlate => 'جارٍ سحب لوحة…';

  @override
  String get loadingData => 'جارٍ التحميل…';

  @override
  String get loadError => 'تعذّر تحميل بياناتك من السحابة.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get allSolved => 'لقد حللت كل لوحات هذا المستوى!';

  @override
  String get scoreLabel => 'النقاط';

  @override
  String get solvedLabel => 'المحلولة';

  @override
  String get skippedLabel => 'المتخطّاة';

  @override
  String get progressTitle => 'التقدّم';

  @override
  String get solvedPlatesTitle => 'اللوحات المحلولة';

  @override
  String get noSolvedYet => 'لم تحلّ أي لوحة بعد. هيا العب!';

  @override
  String get rankingTitle => 'الترتيب';

  @override
  String get rankingEmpty => 'لا توجد نتائج بعد.';

  @override
  String get rankingYou => 'أنت';

  @override
  String get anonymousPlayer => 'لاعب';

  @override
  String get refresh => 'تحديث';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get appearanceSection => 'المظهر';

  @override
  String get themeMode => 'السمة';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get fontSize => 'حجم الخط';

  @override
  String get fontFamily => 'نوع الخط';

  @override
  String get fontPreview => 'معاينة: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'لون السمة';

  @override
  String get customColor => 'لون مخصّص';

  @override
  String get presetThemes => 'سمات جاهزة';

  @override
  String get presetOcean => 'المحيط';

  @override
  String get presetForest => 'الغابة';

  @override
  String get presetSunset => 'الغروب';

  @override
  String get presetLavender => 'الخزامى';

  @override
  String get presetGraphite => 'الجرافيت';

  @override
  String get soundSection => 'الصوت';

  @override
  String get soundEffects => 'المؤثرات الصوتية';

  @override
  String get soundEffectsSubtitle => 'متوقّفة افتراضيًا';

  @override
  String get languageSection => 'اللغة';

  @override
  String get accountSection => 'الحساب';

  @override
  String signedInAs(String email) {
    return 'تم تسجيل الدخول باسم $email';
  }

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get manageAccount => 'إدارة الحساب';

  @override
  String get chooseAvatar => 'اختر صورتك الرمزية';

  @override
  String avatarLabel(int number) {
    return 'الصورة الرمزية $number';
  }

  @override
  String get avatarSaveFailed =>
      'تعذّر الحفظ في السحابة. حُفظت الصورة الرمزية على هذا الجهاز فقط.';

  @override
  String get resetSettings => 'استعادة الإعدادات الافتراضية';

  @override
  String get helpTitle => 'طريقة اللعب';

  @override
  String get helpGoalTitle => 'الهدف';

  @override
  String get helpGoal =>
      'لكل لوحة 4 أرقام. دون تغيير ترتيبها، أدرج العمليات وضع علامة = لتكوين مساواة صحيحة. مثال: مع 8131، ‎√(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'التكوين';

  @override
  String get helpHow =>
      'المس قطعة في السطر لوضع المؤشر (الشريط الملوّن) في الجهة التي لمستها، ثم المس عملية في لوحة المفاتيح لإدراجها هناك؛ يتقدّم المؤشر فيمكنك إدراج عدة عمليات متتالية. ⌫ حذف يزيل العملية التي على يسار المؤشر، ومسح الكل يزيلها جميعًا. يمكنك أيضًا السحب: أفلت عملية بين قطعتين، أو اسحب علامة = لنقلها، أو اسحب عملية خارج السطر لإزالتها.';

  @override
  String get helpScaleTitle => 'الميزان';

  @override
  String get helpScale =>
      'يعرض الميزان قيمة كل طرف. عندما يتوازن تكون المساواة صحيحة: المس تحقّق لتحصل على النقاط.';

  @override
  String get helpRulesTitle => 'القواعد';

  @override
  String get helpRules =>
      'لا يمكن دمج الأرقام (1 و2 لا يصبحان 12) ويجب استخدامها جميعًا. المستوى السهل وحده يقبل القسمة بناتج غير صحيح.';

  @override
  String get helpOrderTitle => 'ترتيب العمليات';

  @override
  String get helpOrder =>
      'تُنفَّذ * و / قبل + و −. ‏√ و∛ و− أمام العدد تنطبق فقط على العدد (أو الأقواس) الذي يليها مباشرة: ‎−3**2 = (−3)**2 = 9 و‎√9! = (√9)! = 6. ‏! تنطبق فقط على العدد (أو الأقواس) الذي يسبقها مباشرة: ‎2*3! = 2*(3!) = 12. استخدم الأقواس لتغيير الترتيب: ‎−(3**2) = −9.';

  @override
  String get helpSkipTitle => 'التخطي';

  @override
  String get helpSkip =>
      'اللوحة صعبة جدًا؟ المس تخطٍّ لترى حلًّا ممكنًا وتحصل على لوحة أخرى. اللوحات التي حللتها لا تعود أبدًا.';

  @override
  String get helpLevelsTitle => 'المستويات';

  @override
  String get helpKeyboardTitle => 'لوحة المفاتيح';

  @override
  String get helpKeyboard =>
      'على الحاسوب اكتب العمليات: + - * (أو x) / ( ) ! ^ (القوة) | (القيمة المطلقة)، r (√)، c (∛)، [ ] (التقريب للأسفل) والأقواس المعقوفة (التقريب للأعلى). Backspace للحذف، والأسهم لتحريك المؤشر، وEnter للتحقّق من المعادلة (والانتقال إلى اللوحة التالية بعد الإجابة الصحيحة).';

  @override
  String get opSqrt => 'الجذر التربيعي';

  @override
  String get opCbrt => 'الجذر التكعيبي';

  @override
  String get opFact => 'المضروب';

  @override
  String get opPow => 'القوة';

  @override
  String get opAbs => 'القيمة المطلقة';

  @override
  String get opFloor => 'التقريب للأسفل';

  @override
  String get opCeil => 'التقريب للأعلى';

  @override
  String get modeLabel => 'نمط اللعب';

  @override
  String get modeRandom => 'عشوائي';

  @override
  String get modeSpecific => 'محدّد';

  @override
  String get modeAdventure => 'مغامرة';

  @override
  String get correctRepeated =>
      'صحيح! لقد حللت هذه اللوحة من قبل، لذا لا تُحتسب لها نقاط.';

  @override
  String get specificTitle => 'اختر لوحة';

  @override
  String get specificPrompt => 'اكتب الأرقام الأربعة للوحة التي تريد حلّها.';

  @override
  String get specificField => 'أرقام اللوحة';

  @override
  String get specificPlay => 'العب';

  @override
  String get specificInvalid => 'اكتب 4 أرقام بالضبط.';

  @override
  String specificUnsolvable(String level) {
    return 'لا حلّ لهذه اللوحة في المستوى $level. جرّب مستوى آخر أو لوحة أخرى.';
  }

  @override
  String get specificAlreadySolved =>
      'لقد حللت هذه اللوحة من قبل: يمكنك لعبها مجددًا لكن دون نقاط.';

  @override
  String get changePlate => 'تغيير اللوحة';

  @override
  String get moneyLabel => 'العملات';

  @override
  String get adventureSolvedLabel => 'اللوحات';

  @override
  String get adventurePotLabel => 'الجائزة';

  @override
  String get adventureIntroTitle => 'نمط المغامرة';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'تبدأ بـ $money عملة ولا تملك إلا + − × ÷ والأقواس. كل إجابة صحيحة تمنحك عملات، وكلما كنت أسرع كبرت الجائزة. التحقّق الخاطئ يكلّف $penalty والتخطي يكلّف $skip. اشترِ عمليات متقدّمة لتسهيل الأمر. إذا نفدت عملاتك تنتهي المغامرة.';
  }

  @override
  String get adventureStart => 'ابدأ المغامرة';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الأفضل: $count لوحة',
      few: 'الأفضل: $count لوحات',
      two: 'الأفضل: لوحتان',
      one: 'الأفضل: لوحة واحدة',
      zero: 'الأفضل: لا لوحات',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: مقفلة، تكلّف $price عملة';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return 'شراء $symbol؟';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'تكلّف $price عملة وتبقى مفتوحة حتى نهاية هذه المغامرة. لديك $money.';
  }

  @override
  String get adventureBuy => 'شراء';

  @override
  String adventureCantAfford(int missing) {
    return 'العملات غير كافية: ينقصك $missing.';
  }

  @override
  String rewardMessage(int coins) {
    return 'صحيح! +$coins عملة';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins عملة';
  }

  @override
  String adventureSkip(int cost) {
    return 'تخطٍّ (−$cost)';
  }

  @override
  String get adventureGiveUp => 'استسلام';

  @override
  String get adventureGiveUpTitle => 'الانسحاب من المغامرة؟';

  @override
  String get adventureGiveUpBody =>
      'تنتهي المغامرة الآن؛ وتُحتسب اللوحات التي حللتها في أفضل نتيجة لك.';

  @override
  String get adventureOverTitle => 'انتهت المغامرة';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حللت $count لوحة.',
      few: 'حللت $count لوحات.',
      two: 'حللت لوحتين.',
      one: 'حللت لوحة واحدة.',
      zero: 'لم تُحلّ أي لوحة.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'رقم قياسي جديد!';

  @override
  String get adventureRestart => 'مغامرة جديدة';

  @override
  String get statAdventureBest => 'أفضل نتيجة في المغامرة';

  @override
  String get helpModesTitle => 'الأنماط';

  @override
  String get helpModes =>
      'عشوائي: تُسحب اللوحات من بين التي لم تحلّها بعد. محدّد: تكتب اللوحة التي تريد حلّها. مغامرة: ابدأ بعملات وبالعمليات الأساسية، واكسب العملات بالحلّ، واخسرها بالخطأ أو التخطي، واشترِ عمليات متقدّمة؛ إذا نفدت العملات انتهت اللعبة.';

  @override
  String get difficultyLabel => 'صعوبة اللوحة';

  @override
  String get difficultyShort => 'اللوحة';

  @override
  String get difficultyAny => 'أي صعوبة';

  @override
  String get difficultyEasy => 'سهلة';

  @override
  String get difficultyIntermediate => 'متوسطة';

  @override
  String get difficultyHard => 'صعبة';

  @override
  String get difficultyVeryHard => 'صعبة جدًا';

  @override
  String get difficultyHardest => 'قصوى';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'مكافأة +$bonus',
      zero: 'بلا مكافأة',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'لم تعد هناك لوحات بصعوبة $difficulty لها حل في المستوى $level. اختر صعوبة أخرى أو مستوى آخر.';
  }

  @override
  String get helpDifficultyTitle => 'صعوبة اللوحة';

  @override
  String get helpDifficulty =>
      'إلى جانب المستوى الذي يحدد العمليات المسموح بها، لكل لوحة صعوبة بحسب مدى صعوبة إيجاد حل لها: سهلة أو متوسطة أو صعبة أو صعبة جدًا أو قصوى. تُظهر الشارة بجانب اللوحة صعوبتها، وفي الوضع العشوائي يمكنك اختيار صعوبة اللوحات التي تظهر. اللوحات الأصعب تمنح نقاطًا إضافية: +1 للمتوسطة و+2 للصعبة و+3 للصعبة جدًا و+5 للقصوى.';
}
