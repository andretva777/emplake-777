// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'எண் பலகையில் உள்ள நான்கு இலக்கங்களைக் கொண்டு சரியான சமன்பாடு அமையுங்கள்.';

  @override
  String get groupMembersTitle => 'குழு உறுப்பினர்கள்';

  @override
  String get languageLabel => 'மொழி';

  @override
  String get navGame => 'விளையாட்டு';

  @override
  String get navProgress => 'முன்னேற்றம்';

  @override
  String get navHelp => 'உதவி';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get levelLabel => 'நிலை';

  @override
  String get levelEasy => 'எளிது';

  @override
  String get levelIntermediate => 'நடுத்தரம்';

  @override
  String get levelAdvanced => 'மேம்பட்டது';

  @override
  String get levelHard => 'கடினம்';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'ஒரு பலகைக்கு $points புள்ளிகள்',
      one: 'ஒரு பலகைக்கு $points புள்ளி',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'பிரேசில்';

  @override
  String get leftSide => 'இடப் பக்கம்';

  @override
  String get rightSide => 'வலப் பக்கம்';

  @override
  String get formulaLabel => 'சூத்திரம்';

  @override
  String get operatorsLabel => 'செயலிகள்';

  @override
  String get editHint =>
      'கர்சரை வைக்க துண்டுகளுக்கு இடையில் தட்டுங்கள், பின் ஒரு செயலியைத் தட்டி அங்கே செருகுங்கள் (அல்லது செயலியை வரிசைக்கு இழுங்கள்).';

  @override
  String get verify => 'சரிபார்';

  @override
  String get skip => 'தவிர்';

  @override
  String get nextPlate => 'அடுத்த பலகை';

  @override
  String get clear => 'அனைத்தையும் அழி';

  @override
  String get deleteOperator => 'அழி';

  @override
  String get moveLeft => 'இடப்புறம் நகர்த்து';

  @override
  String get moveRight => 'வலப்புறம் நகர்த்து';

  @override
  String get removeOperator => 'விசைப்பலகைக்குத் திருப்பு';

  @override
  String get soundOn => 'ஒலி இயக்கத்தில்';

  @override
  String get soundOff => 'ஒலி அணைப்பில்';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'சரி! +$points புள்ளிகள்',
      one: 'சரி! +$points புள்ளி',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'இரு பக்கங்களும் வேறுபடுகின்றன: $left ≠ $right';
  }

  @override
  String get saveError =>
      'மேகத்தில் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபாருங்கள்.';

  @override
  String get errEmptySide =>
      'சம குறியின் ஒவ்வொரு பக்கத்திலும் குறைந்தது ஒரு இலக்கம் வேண்டும்.';

  @override
  String get errMissingOperator =>
      'இரண்டு மதிப்புகளுக்கு இடையில் ஒரு செயலி இல்லை (இலக்கங்களை ஒட்டக்கூடாது).';

  @override
  String get errMissingOperand => 'செயல்பட எதுவும் இல்லாத ஒரு செயலி உள்ளது.';

  @override
  String errUnbalanced(String symbol) {
    return '$symbol குறிக்கு இணை இல்லை.';
  }

  @override
  String get errUnexpected => 'கோவை முழுமையாக இல்லை.';

  @override
  String get errDivisionByZero => 'பூஜ்ஜியத்தால் வகுத்தல்.';

  @override
  String get errNonIntegerDivision =>
      'இந்த நிலையில் வகுத்தலின் விடை முழு எண்ணாக இருக்க வேண்டும்.';

  @override
  String get errNegativeRoot => 'எதிர்ம எண்ணுக்கு மெய்யான வர்க்கமூலம் இல்லை.';

  @override
  String get errInvalidFactorial =>
      'தொடர்பெருக்கம் 0 முதல் 17 வரையிலான முழு எண்களுக்கு மட்டுமே.';

  @override
  String get errInvalidPower => 'இந்த அடுக்குக்கு மெய்யான விடை இல்லை.';

  @override
  String get errOverflow => 'விடை மிகப் பெரியது.';

  @override
  String errNotAllowed(String symbol) {
    return 'இந்த நிலையில் $symbol செயலிக்கு அனுமதி இல்லை.';
  }

  @override
  String get skipDialogTitle => 'பலகை தவிர்க்கப்பட்டது';

  @override
  String get skipSolutionIntro => 'சாத்தியமான ஒரு தீர்வு:';

  @override
  String get continueLabel => 'தொடர்';

  @override
  String get close => 'மூடு';

  @override
  String get cancel => 'ரத்துசெய்';

  @override
  String get loadingPlate => 'பலகை தேர்ந்தெடுக்கப்படுகிறது…';

  @override
  String get loadingData => 'ஏற்றுகிறது…';

  @override
  String get loadError => 'உங்கள் தரவை மேகத்திலிருந்து ஏற்ற முடியவில்லை.';

  @override
  String get retry => 'மீண்டும் முயல்';

  @override
  String get allSolved =>
      'இந்த நிலையின் எல்லா பலகைகளையும் தீர்த்துவிட்டீர்கள்!';

  @override
  String get scoreLabel => 'புள்ளிகள்';

  @override
  String get solvedLabel => 'தீர்த்தவை';

  @override
  String get skippedLabel => 'தவிர்த்தவை';

  @override
  String get progressTitle => 'முன்னேற்றம்';

  @override
  String get solvedPlatesTitle => 'தீர்த்த பலகைகள்';

  @override
  String get noSolvedYet =>
      'இன்னும் எந்தப் பலகையும் தீர்க்கவில்லை. விளையாடுங்கள்!';

  @override
  String get rankingTitle => 'தரவரிசை';

  @override
  String get rankingEmpty => 'இன்னும் மதிப்பெண்கள் இல்லை.';

  @override
  String get rankingYou => 'நீங்கள்';

  @override
  String get anonymousPlayer => 'விளையாட்டாளர்';

  @override
  String get refresh => 'புதுப்பி';

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get appearanceSection => 'தோற்றம்';

  @override
  String get themeMode => 'தீம்';

  @override
  String get themeSystem => 'சாதனம்';

  @override
  String get themeLight => 'வெளிர்';

  @override
  String get themeDark => 'இருள்';

  @override
  String get fontSize => 'எழுத்து அளவு';

  @override
  String get fontFamily => 'எழுத்துரு';

  @override
  String get fontPreview => 'முன்னோட்டம்: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'தீம் நிறம்';

  @override
  String get customColor => 'சொந்த நிறம்';

  @override
  String get presetThemes => 'தயாரான தீம்கள்';

  @override
  String get presetOcean => 'கடல்';

  @override
  String get presetForest => 'காடு';

  @override
  String get presetSunset => 'சூரிய அஸ்தமனம்';

  @override
  String get presetLavender => 'லாவெண்டர்';

  @override
  String get presetGraphite => 'கிராஃபைட்';

  @override
  String get soundSection => 'ஒலி';

  @override
  String get soundEffects => 'ஒலி விளைவுகள்';

  @override
  String get soundEffectsSubtitle => 'இயல்பாக அணைப்பில்';

  @override
  String get languageSection => 'மொழி';

  @override
  String get accountSection => 'கணக்கு';

  @override
  String signedInAs(String email) {
    return '$email ஆக உள்நுழைந்துள்ளீர்கள்';
  }

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get manageAccount => 'கணக்கை நிர்வகி';

  @override
  String get chooseAvatar => 'உங்கள் அவதாரைத் தேர்ந்தெடுங்கள்';

  @override
  String avatarLabel(int number) {
    return 'அவதார் $number';
  }

  @override
  String get avatarSaveFailed =>
      'மேகத்தில் சேமிக்க முடியவில்லை. அவதார் இந்தச் சாதனத்தில் மட்டும் சேமிக்கப்பட்டது.';

  @override
  String get resetSettings => 'இயல்புநிலைக்குத் திருப்பு';

  @override
  String get helpTitle => 'எப்படி விளையாடுவது';

  @override
  String get helpGoalTitle => 'இலக்கு';

  @override
  String get helpGoal =>
      'ஒவ்வொரு பலகையிலும் 4 இலக்கங்கள் உள்ளன. அவற்றின் வரிசையை மாற்றாமல் செயலிகளைச் செருகி = குறியை வைத்து சரியான சமன்பாடு அமையுங்கள். எடுத்துக்காட்டு: 8131 உடன் √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'அமைத்தல்';

  @override
  String get helpHow =>
      'வரிசையில் ஒரு துண்டைத் தட்டினால் கர்சர் (வண்ணக் கோடு) தட்டிய பக்கத்துக்கு வரும்; பின் விசைப்பலகையில் ஒரு செயலியைத் தட்டி அங்கே செருகுங்கள். கர்சர் முன்னேறுவதால் தொடர்ந்து பல செருகலாம். ⌫ அழி கர்சரின் இடப்புறச் செயலியை நீக்கும்; அனைத்தையும் அழி எல்லாவற்றையும் நீக்கும். இழுக்கவும் முடியும்: இரண்டு துண்டுகளுக்கு இடையில் செயலியை விடுங்கள், = குறியை இழுத்து நகர்த்துங்கள், அல்லது செயலியை வரிசைக்கு வெளியே இழுத்து நீக்குங்கள்.';

  @override
  String get helpScaleTitle => 'தராசு';

  @override
  String get helpScale =>
      'தராசு ஒவ்வொரு பக்கத்தின் மதிப்பைக் காட்டும். சமநிலையில் இருந்தால் சமன்பாடு சரி: புள்ளி பெற சரிபார் என்பதைத் தட்டுங்கள்.';

  @override
  String get helpRulesTitle => 'விதிகள்';

  @override
  String get helpRules =>
      'இலக்கங்களை ஒட்டக்கூடாது (1 மற்றும் 2 சேர்ந்து 12 ஆகாது), எல்லாவற்றையும் பயன்படுத்த வேண்டும். எளிது நிலையில் மட்டுமே முழு எண் அல்லாத விடை தரும் வகுத்தல் ஏற்கப்படும்.';

  @override
  String get helpOrderTitle => 'கணக்கிடும் வரிசை';

  @override
  String get helpOrder =>
      '* மற்றும் / முதலில், + மற்றும் − பிறகு. எண்ணுக்கு முன் உள்ள √, ∛ அல்லது − உடனடியாக அடுத்துள்ள எண்ணுக்கு (அல்லது அடைப்புக்கு) மட்டுமே பொருந்தும்: −3**2 = (−3)**2 = 9, √9! = (√9)! = 6. ! உடனடியாக முன்னுள்ள எண்ணுக்கு (அல்லது அடைப்புக்கு) மட்டுமே பொருந்தும்: 2*3! = 2*(3!) = 12. வரிசையை மாற்ற அடைப்புகளைப் பயன்படுத்துங்கள்: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'தவிர்த்தல்';

  @override
  String get helpSkip =>
      'பலகை மிகக் கடினமா? தவிர் என்பதைத் தட்டி சாத்தியமான தீர்வைப் பார்த்து வேறு பலகையைப் பெறுங்கள். தீர்த்த பலகைகள் மீண்டும் வராது.';

  @override
  String get helpLevelsTitle => 'நிலைகள்';

  @override
  String get helpKeyboardTitle => 'விசைப்பலகை';

  @override
  String get helpKeyboard =>
      'கணினியில் செயலிகளைத் தட்டச்சு செய்யுங்கள்: + - * (அல்லது x) / ( ) ! ^ (அடுக்கு) | (தனி மதிப்பு), r (√), c (∛), [ ] (கீழ் முழுமை) மற்றும் நெளி அடைப்புகள் (மேல் முழுமை). Backspace அழிக்கும், அம்புக்குறி விசைகள் கர்சரை நகர்த்தும், Enter சமன்பாட்டைச் சரிபார்க்கும் (சரியான விடைக்குப் பின் அடுத்த பலகைக்குச் செல்லும்).';

  @override
  String get opSqrt => 'வர்க்கமூலம்';

  @override
  String get opCbrt => 'கனமூலம்';

  @override
  String get opFact => 'தொடர்பெருக்கம்';

  @override
  String get opPow => 'அடுக்கு';

  @override
  String get opAbs => 'தனி மதிப்பு';

  @override
  String get opFloor => 'கீழ் முழுமை';

  @override
  String get opCeil => 'மேல் முழுமை';

  @override
  String get modeLabel => 'விளையாட்டு முறை';

  @override
  String get modeRandom => 'சீரற்றது';

  @override
  String get modeSpecific => 'குறிப்பிட்டது';

  @override
  String get modeAdventure => 'சாகசம்';

  @override
  String get correctRepeated =>
      'சரி! இந்தப் பலகையை முன்பே தீர்த்துவிட்டதால் புள்ளிகள் இல்லை.';

  @override
  String get specificTitle => 'பலகையைத் தேர்ந்தெடுங்கள்';

  @override
  String get specificPrompt =>
      'தீர்க்க விரும்பும் பலகையின் 4 இலக்கங்களைத் தட்டச்சு செய்யுங்கள்.';

  @override
  String get specificField => 'பலகை இலக்கங்கள்';

  @override
  String get specificPlay => 'விளையாடு';

  @override
  String get specificInvalid => 'சரியாக 4 இலக்கங்களைத் தட்டச்சு செய்யுங்கள்.';

  @override
  String specificUnsolvable(String level) {
    return 'இந்தப் பலகைக்கு $level நிலையில் தீர்வு இல்லை. வேறு நிலையோ வேறு பலகையோ முயலுங்கள்.';
  }

  @override
  String get specificAlreadySolved =>
      'இந்தப் பலகையை ஏற்கனவே தீர்த்துவிட்டீர்கள்: மீண்டும் விளையாடலாம், ஆனால் புள்ளிகள் இல்லை.';

  @override
  String get changePlate => 'பலகையை மாற்று';

  @override
  String get moneyLabel => 'நாணயங்கள்';

  @override
  String get adventureSolvedLabel => 'பலகைகள்';

  @override
  String get adventurePotLabel => 'பரிசு';

  @override
  String get adventureIntroTitle => 'சாகச முறை';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return '$money நாணயங்களுடனும் + − × ÷ மற்றும் அடைப்புகளுடனும் மட்டுமே தொடங்குகிறீர்கள். ஒவ்வொரு சரியான விடைக்கும் நாணயங்கள் கிடைக்கும்; எவ்வளவு வேகமோ அவ்வளவு பெரிய பரிசு. தவறான சரிபார்ப்புக்கு $penalty, தவிர்ப்புக்கு $skip செலவாகும். எளிதாக்க மேம்பட்ட செயலிகளை வாங்குங்கள். நாணயங்கள் தீர்ந்தால் சாகசம் முடியும்.';
  }

  @override
  String get adventureStart => 'சாகசத்தைத் தொடங்கு';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'சிறந்தது: $count பலகைகள்',
      one: 'சிறந்தது: $count பலகை',
      zero: 'சிறந்தது: பலகைகள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: பூட்டப்பட்டது, விலை $price நாணயங்கள்';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '$symbol வாங்கவா?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'விலை $price நாணயங்கள்; இந்தச் சாகசம் முடியும் வரை திறந்திருக்கும். உங்களிடம் $money உள்ளது.';
  }

  @override
  String get adventureBuy => 'வாங்கு';

  @override
  String adventureCantAfford(int missing) {
    return 'போதுமான நாணயங்கள் இல்லை: இன்னும் $missing வேண்டும்.';
  }

  @override
  String rewardMessage(int coins) {
    return 'சரி! +$coins நாணயங்கள்';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins நாணயங்கள்';
  }

  @override
  String adventureSkip(int cost) {
    return 'தவிர் (−$cost)';
  }

  @override
  String get adventureGiveUp => 'கைவிடு';

  @override
  String get adventureGiveUpTitle => 'சாகசத்தைக் கைவிடவா?';

  @override
  String get adventureGiveUpBody =>
      'சாகசம் இப்போதே முடியும்; தீர்த்த பலகைகள் உங்கள் சிறந்த சாதனையில் கணக்கிடப்படும்.';

  @override
  String get adventureOverTitle => 'சாகசம் முடிந்தது';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பலகைகளைத் தீர்த்தீர்கள்.',
      one: '$count பலகையைத் தீர்த்தீர்கள்.',
      zero: 'எந்தப் பலகையும் தீர்க்கப்படவில்லை.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'புதிய சாதனை!';

  @override
  String get adventureRestart => 'புதிய சாகசம்';

  @override
  String get statAdventureBest => 'சாகசச் சிறந்த சாதனை';

  @override
  String get helpModesTitle => 'முறைகள்';

  @override
  String get helpModes =>
      'சீரற்றது: நீங்கள் இன்னும் தீர்க்காத பலகைகளிலிருந்து தேர்ந்தெடுக்கப்படும். குறிப்பிட்டது: தீர்க்க விரும்பும் பலகையைத் தட்டச்சு செய்கிறீர்கள். சாகசம்: நாணயங்களுடனும் அடிப்படைச் செயலிகளுடனும் தொடங்கி, தீர்த்து நாணயம் ஈட்டுங்கள், தவறு அல்லது தவிர்ப்பால் இழப்பீர்கள், மேம்பட்ட செயலிகளை வாங்கலாம்; நாணயங்கள் தீர்ந்தால் விளையாட்டு முடியும்.';

  @override
  String get difficultyLabel => 'பலகையின் கடினம்';

  @override
  String get difficultyShort => 'பலகை';

  @override
  String get difficultyAny => 'ஏதேனும்';

  @override
  String get difficultyEasy => 'எளிது';

  @override
  String get difficultyIntermediate => 'நடுத்தரம்';

  @override
  String get difficultyHard => 'கடினம்';

  @override
  String get difficultyVeryHard => 'மிகக் கடினம்';

  @override
  String get difficultyHardest => 'உச்சம்';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'போனஸ் +$bonus',
      zero: 'போனஸ் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return '$level நிலையில் தீர்வுள்ள $difficulty கடினப் பலகைகள் இனி இல்லை. வேறு கடினத்தையோ நிலையையோ தேர்ந்தெடுங்கள்.';
  }

  @override
  String get helpDifficultyTitle => 'பலகையின் கடினம்';

  @override
  String get helpDifficulty =>
      'பயன்படுத்தக்கூடிய செயலிகளைத் தீர்மானிக்கும் நிலையைத் தவிர, தீர்வு காண்பது எவ்வளவு கடினம் என்பதைப் பொறுத்து ஒவ்வொரு பலகைக்கும் ஒரு கடினம் உண்டு: எளிது, நடுத்தரம், கடினம், மிகக் கடினம் அல்லது உச்சம். பலகையின் அருகில் உள்ள பதக்கம் அதன் கடினத்தைக் காட்டும்; சீரற்ற முறையில் வரும் பலகைகளின் கடினத்தை நீங்கள் தேர்ந்தெடுக்கலாம். கடினமான பலகைகளுக்குக் கூடுதல் புள்ளிகள்: நடுத்தரம் +1, கடினம் +2, மிகக் கடினம் +3, உச்சம் +5.';
}
