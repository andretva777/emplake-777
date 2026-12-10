// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'নম্বর প্লেটের চারটি অঙ্ক দিয়ে একটি সঠিক সমতা তৈরি করুন।';

  @override
  String get groupMembersTitle => 'দলের সদস্য';

  @override
  String get languageLabel => 'ভাষা';

  @override
  String get navGame => 'খেলা';

  @override
  String get navProgress => 'অগ্রগতি';

  @override
  String get navHelp => 'সাহায্য';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get levelLabel => 'স্তর';

  @override
  String get levelEasy => 'সহজ';

  @override
  String get levelIntermediate => 'মাঝারি';

  @override
  String get levelAdvanced => 'উন্নত';

  @override
  String get levelHard => 'কঠিন';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'প্রতি প্লেটে $points পয়েন্ট',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'ব্রাজিল';

  @override
  String get leftSide => 'বাম পক্ষ';

  @override
  String get rightSide => 'ডান পক্ষ';

  @override
  String get formulaLabel => 'সূত্র';

  @override
  String get operatorsLabel => 'অপারেটর';

  @override
  String get editHint =>
      'কার্সর রাখতে টুকরোগুলোর মাঝে ট্যাপ করুন, তারপর একটি অপারেটরে ট্যাপ করে সেখানে বসান (অথবা অপারেটরটি টেনে সারিতে আনুন)।';

  @override
  String get verify => 'যাচাই করুন';

  @override
  String get skip => 'এড়িয়ে যান';

  @override
  String get nextPlate => 'পরের প্লেট';

  @override
  String get clear => 'সব মুছুন';

  @override
  String get deleteOperator => 'মুছুন';

  @override
  String get moveLeft => 'বামে সরান';

  @override
  String get moveRight => 'ডানে সরান';

  @override
  String get removeOperator => 'কিপ্যাডে ফেরত দিন';

  @override
  String get soundOn => 'শব্দ চালু';

  @override
  String get soundOff => 'শব্দ বন্ধ';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'সঠিক! +$points পয়েন্ট',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'দুই পক্ষ আলাদা: $left ≠ $right';
  }

  @override
  String get saveError => 'ক্লাউডে সংরক্ষণ করা যায়নি। আপনার সংযোগ দেখুন।';

  @override
  String get errEmptySide =>
      'সমান চিহ্নের প্রতিটি দিকে অন্তত একটি অঙ্ক থাকতে হবে।';

  @override
  String get errMissingOperator =>
      'দুটি মানের মাঝে একটি অপারেটর নেই (অঙ্ক জোড়া লাগানো যায় না)।';

  @override
  String get errMissingOperand => 'এমন একটি অপারেটর আছে যার কাজ করার কিছু নেই।';

  @override
  String errUnbalanced(String symbol) {
    return '$symbol চিহ্নের জোড়া নেই।';
  }

  @override
  String get errUnexpected => 'রাশিটি অসম্পূর্ণ।';

  @override
  String get errDivisionByZero => 'শূন্য দিয়ে ভাগ।';

  @override
  String get errNonIntegerDivision => 'এই স্তরে ভাগফল পূর্ণসংখ্যা হতে হবে।';

  @override
  String get errNegativeRoot => 'ঋণাত্মক সংখ্যার কোনো বাস্তব বর্গমূল নেই।';

  @override
  String get errInvalidFactorial =>
      'ফ্যাক্টোরিয়াল কেবল 0 থেকে 17 পর্যন্ত পূর্ণসংখ্যার জন্য।';

  @override
  String get errInvalidPower => 'এই ঘাতের কোনো বাস্তব ফল নেই।';

  @override
  String get errOverflow => 'ফলাফল অনেক বড়।';

  @override
  String errNotAllowed(String symbol) {
    return 'এই স্তরে $symbol অপারেটরের অনুমতি নেই।';
  }

  @override
  String get skipDialogTitle => 'প্লেট এড়ানো হয়েছে';

  @override
  String get skipSolutionIntro => 'একটি সম্ভাব্য সমাধান ছিল:';

  @override
  String get continueLabel => 'চালিয়ে যান';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get cancel => 'বাতিল';

  @override
  String get loadingPlate => 'প্লেট বাছাই হচ্ছে…';

  @override
  String get loadingData => 'লোড হচ্ছে…';

  @override
  String get loadError => 'ক্লাউড থেকে আপনার ডেটা লোড করা যায়নি।';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get allSolved => 'আপনি এই স্তরের সব প্লেট সমাধান করেছেন!';

  @override
  String get scoreLabel => 'পয়েন্ট';

  @override
  String get solvedLabel => 'সমাধান';

  @override
  String get skippedLabel => 'এড়ানো';

  @override
  String get progressTitle => 'অগ্রগতি';

  @override
  String get solvedPlatesTitle => 'সমাধান করা প্লেট';

  @override
  String get noSolvedYet => 'এখনো কোনো প্লেট সমাধান হয়নি। চলুন খেলি!';

  @override
  String get rankingTitle => 'র‍্যাংকিং';

  @override
  String get rankingEmpty => 'এখনো কোনো স্কোর নেই।';

  @override
  String get rankingYou => 'আপনি';

  @override
  String get anonymousPlayer => 'খেলোয়াড়';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get appearanceSection => 'চেহারা';

  @override
  String get themeMode => 'থিম';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'গাঢ়';

  @override
  String get fontSize => 'ফন্টের আকার';

  @override
  String get fontFamily => 'ফন্ট';

  @override
  String get fontPreview => 'প্রাকদর্শন: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'থিমের রং';

  @override
  String get customColor => 'নিজের রং';

  @override
  String get presetThemes => 'তৈরি থিম';

  @override
  String get presetOcean => 'সমুদ্র';

  @override
  String get presetForest => 'বন';

  @override
  String get presetSunset => 'সূর্যাস্ত';

  @override
  String get presetLavender => 'ল্যাভেন্ডার';

  @override
  String get presetGraphite => 'গ্রাফাইট';

  @override
  String get soundSection => 'শব্দ';

  @override
  String get soundEffects => 'শব্দ প্রভাব';

  @override
  String get soundEffectsSubtitle => 'শুরুতে বন্ধ';

  @override
  String get languageSection => 'ভাষা';

  @override
  String get accountSection => 'অ্যাকাউন্ট';

  @override
  String signedInAs(String email) {
    return '$email হিসেবে সাইন ইন';
  }

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get manageAccount => 'অ্যাকাউন্ট পরিচালনা';

  @override
  String get chooseAvatar => 'আপনার অবতার বেছে নিন';

  @override
  String avatarLabel(int number) {
    return 'অবতার $number';
  }

  @override
  String get avatarSaveFailed =>
      'ক্লাউডে সংরক্ষণ করা যায়নি। অবতারটি কেবল এই ডিভাইসে সংরক্ষিত হয়েছে।';

  @override
  String get resetSettings => 'ডিফল্টে ফেরান';

  @override
  String get helpTitle => 'কীভাবে খেলবেন';

  @override
  String get helpGoalTitle => 'লক্ষ্য';

  @override
  String get helpGoal =>
      'প্রতিটি প্লেটে 4টি অঙ্ক থাকে। ক্রম না বদলে অপারেটর বসান এবং = চিহ্ন রেখে একটি সঠিক সমতা তৈরি করুন। উদাহরণ: 8131 দিয়ে √(8 + 1) = 3 ** 1।';

  @override
  String get helpHowTitle => 'তৈরি করা';

  @override
  String get helpHow =>
      'সারির কোনো টুকরোয় ট্যাপ করলে কার্সর (রঙিন দাগ) সেই দিকে যাবে, তারপর কিপ্যাডের অপারেটরে ট্যাপ করে সেখানে বসান; কার্সর এগিয়ে যায়, তাই পরপর কয়েকটি বসাতে পারেন। ⌫ মুছুন কার্সরের বাম দিকের অপারেটর সরায় এবং সব মুছুন সবগুলো সরায়। টেনেও আনতে পারেন: দুটি টুকরোর মাঝে অপারেটর ছাড়ুন, = টেনে সরান, অথবা অপারেটর সারির বাইরে টেনে সরিয়ে দিন।';

  @override
  String get helpScaleTitle => 'দাঁড়িপাল্লা';

  @override
  String get helpScale =>
      'দাঁড়িপাল্লা প্রতিটি পক্ষের মান দেখায়। ভারসাম্যে থাকলে সমতাটি সঠিক: পয়েন্ট পেতে যাচাই করুন-এ ট্যাপ করুন।';

  @override
  String get helpRulesTitle => 'নিয়ম';

  @override
  String get helpRules =>
      'অঙ্ক জোড়া লাগানো যায় না (1 আর 2 মিলে 12 হয় না) এবং সবগুলো ব্যবহার করতে হবে। শুধু সহজ স্তরে অপূর্ণ ফলের ভাগ চলে।';

  @override
  String get helpOrderTitle => 'গণনার ক্রম';

  @override
  String get helpOrder =>
      '* আর / আগে, + আর − পরে হয়। সংখ্যার আগে √, ∛ বা − ঠিক পরের সংখ্যা (বা বন্ধনী) এর উপরই কাজ করে: −3**2 = (−3)**2 = 9 এবং √9! = (√9)! = 6। ! ঠিক আগের সংখ্যা (বা বন্ধনী) এর উপরই কাজ করে: 2*3! = 2*(3!) = 12। ক্রম বদলাতে বন্ধনী ব্যবহার করুন: −(3**2) = −9।';

  @override
  String get helpSkipTitle => 'এড়িয়ে যাওয়া';

  @override
  String get helpSkip =>
      'প্লেট খুব কঠিন? এড়িয়ে যান-এ ট্যাপ করে একটি সম্ভাব্য সমাধান দেখুন ও আরেকটি প্লেট নিন। সমাধান করা প্লেট আর আসে না।';

  @override
  String get helpLevelsTitle => 'স্তর';

  @override
  String get helpKeyboardTitle => 'কীবোর্ড';

  @override
  String get helpKeyboard =>
      'কম্পিউটারে অপারেটর টাইপ করুন: + - * (বা x) / ( ) ! ^ (ঘাত) | (পরম মান), r (√), c (∛), [ ] (নিচে রাউন্ড) এবং দ্বিতীয় বন্ধনী (উপরে রাউন্ড)। Backspace মোছে, তীর কী কার্সর সরায় এবং Enter সমীকরণ যাচাই করে (সঠিক উত্তরের পরে পরের প্লেটে যায়)।';

  @override
  String get opSqrt => 'বর্গমূল';

  @override
  String get opCbrt => 'ঘনমূল';

  @override
  String get opFact => 'ফ্যাক্টোরিয়াল';

  @override
  String get opPow => 'ঘাত';

  @override
  String get opAbs => 'পরম মান';

  @override
  String get opFloor => 'নিচে রাউন্ড';

  @override
  String get opCeil => 'উপরে রাউন্ড';

  @override
  String get modeLabel => 'খেলার মোড';

  @override
  String get modeRandom => 'এলোমেলো';

  @override
  String get modeSpecific => 'নির্দিষ্ট';

  @override
  String get modeAdventure => 'অভিযান';

  @override
  String get correctRepeated =>
      'সঠিক! আপনি এই প্লেট আগে সমাধান করেছেন, তাই কোনো পয়েন্ট নেই।';

  @override
  String get specificTitle => 'প্লেট বাছুন';

  @override
  String get specificPrompt =>
      'যে প্লেট সমাধান করতে চান তার 4টি অঙ্ক টাইপ করুন।';

  @override
  String get specificField => 'প্লেটের অঙ্ক';

  @override
  String get specificPlay => 'খেলুন';

  @override
  String get specificInvalid => 'ঠিক 4টি অঙ্ক টাইপ করুন।';

  @override
  String specificUnsolvable(String level) {
    return 'এই প্লেটের $level স্তরে কোনো সমাধান নেই। অন্য স্তর বা অন্য প্লেট চেষ্টা করুন।';
  }

  @override
  String get specificAlreadySolved =>
      'আপনি এই প্লেট আগেই সমাধান করেছেন: আবার খেলতে পারেন, তবে পয়েন্ট পাবেন না।';

  @override
  String get changePlate => 'প্লেট বদলান';

  @override
  String get moneyLabel => 'কয়েন';

  @override
  String get adventureSolvedLabel => 'প্লেট';

  @override
  String get adventurePotLabel => 'পুরস্কার';

  @override
  String get adventureIntroTitle => 'অভিযান মোড';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'আপনি $money কয়েন আর শুধু + − × ÷ ও বন্ধনী নিয়ে শুরু করেন। প্রতিটি সঠিক উত্তরে কয়েন মেলে, যত দ্রুত তত বড় পুরস্কার। ভুল যাচাইয়ে $penalty আর এড়ালে $skip খরচ হয়। সহজ করতে উন্নত অপারেটর কিনুন। কয়েন ফুরোলে অভিযান শেষ।';
  }

  @override
  String get adventureStart => 'অভিযান শুরু করুন';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সেরা: $countটি প্লেট',
      zero: 'সেরা: কোনো প্লেট নেই',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: বন্ধ, দাম $price কয়েন';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '$symbol কিনবেন?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'দাম $price কয়েন এবং এই অভিযানের শেষ পর্যন্ত খোলা থাকবে। আপনার আছে $money।';
  }

  @override
  String get adventureBuy => 'কিনুন';

  @override
  String adventureCantAfford(int missing) {
    return 'যথেষ্ট কয়েন নেই: আরও $missing লাগবে।';
  }

  @override
  String rewardMessage(int coins) {
    return 'সঠিক! +$coins কয়েন';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins কয়েন';
  }

  @override
  String adventureSkip(int cost) {
    return 'এড়িয়ে যান (−$cost)';
  }

  @override
  String get adventureGiveUp => 'হাল ছাড়ুন';

  @override
  String get adventureGiveUpTitle => 'অভিযান ছেড়ে দেবেন?';

  @override
  String get adventureGiveUpBody =>
      'অভিযান এখনই শেষ হবে; সমাধান করা প্লেটগুলো আপনার সেরা রেকর্ডে গোনা হবে।';

  @override
  String get adventureOverTitle => 'অভিযান শেষ';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আপনি $countটি প্লেট সমাধান করেছেন।',
      zero: 'কোনো প্লেট সমাধান হয়নি।',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'নতুন রেকর্ড!';

  @override
  String get adventureRestart => 'নতুন অভিযান';

  @override
  String get statAdventureBest => 'অভিযানের সেরা';

  @override
  String get helpModesTitle => 'মোড';

  @override
  String get helpModes =>
      'এলোমেলো: যে প্লেট এখনো সমাধান করেননি সেগুলো থেকে বাছাই হয়। নির্দিষ্ট: আপনি যে প্লেট সমাধান করতে চান তা টাইপ করেন। অভিযান: কয়েন ও মৌলিক অপারেটর নিয়ে শুরু করুন, সমাধান করে কয়েন জিতুন, ভুল বা এড়ালে হারান এবং উন্নত অপারেটর কিনুন; কয়েন ফুরোলে খেলা শেষ।';

  @override
  String get difficultyLabel => 'প্লেটের কাঠিন্য';

  @override
  String get difficultyShort => 'প্লেট';

  @override
  String get difficultyAny => 'যেকোনো';

  @override
  String get difficultyEasy => 'সহজ';

  @override
  String get difficultyIntermediate => 'মাঝারি';

  @override
  String get difficultyHard => 'কঠিন';

  @override
  String get difficultyVeryHard => 'খুব কঠিন';

  @override
  String get difficultyHardest => 'চরম';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'বোনাস +$bonus',
      zero: 'কোনো বোনাস নেই',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return '$level স্তরে সমাধানযোগ্য $difficulty কাঠিন্যের আর কোনো প্লেট নেই। অন্য কাঠিন্য বা স্তর বেছে নিন।';
  }

  @override
  String get helpDifficultyTitle => 'প্লেটের কাঠিন্য';

  @override
  String get helpDifficulty =>
      'স্তর ছাড়াও, যা ঠিক করে কোন অপারেটর চলবে, প্রতিটি প্লেটের একটি কাঠিন্য আছে, সমাধান খুঁজে পাওয়া কতটা কঠিন তার ভিত্তিতে: সহজ, মাঝারি, কঠিন, খুব কঠিন বা চরম। প্লেটের পাশের ব্যাজ তার কাঠিন্য দেখায়, আর এলোমেলো মোডে আপনি কোন কাঠিন্যের প্লেট আসবে তা বেছে নিতে পারেন। কঠিন প্লেটে বাড়তি পয়েন্ট মেলে: মাঝারি +1, কঠিন +2, খুব কঠিন +3 এবং চরম +5।';
}
