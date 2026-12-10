// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'നമ്പർ പ്ലേറ്റിലെ നാല് അക്കങ്ങൾ കൊണ്ട് ശരിയായ ഒരു സമവാക്യം ഉണ്ടാക്കൂ.';

  @override
  String get groupMembersTitle => 'ഗ്രൂപ്പ് അംഗങ്ങൾ';

  @override
  String get languageLabel => 'ഭാഷ';

  @override
  String get navGame => 'കളി';

  @override
  String get navProgress => 'പുരോഗതി';

  @override
  String get navHelp => 'സഹായം';

  @override
  String get navSettings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get levelLabel => 'നില';

  @override
  String get levelEasy => 'എളുപ്പം';

  @override
  String get levelIntermediate => 'ഇടത്തരം';

  @override
  String get levelAdvanced => 'ഉയർന്നത്';

  @override
  String get levelHard => 'കഠിനം';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'ഒരു പ്ലേറ്റിന് $points പോയിന്റ്',
      one: 'ഒരു പ്ലേറ്റിന് $points പോയിന്റ്',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'ബ്രസീൽ';

  @override
  String get leftSide => 'ഇടതുവശം';

  @override
  String get rightSide => 'വലതുവശം';

  @override
  String get formulaLabel => 'സൂത്രവാക്യം';

  @override
  String get operatorsLabel => 'ഓപ്പറേറ്ററുകൾ';

  @override
  String get editHint =>
      'കർസർ വെക്കാൻ കഷണങ്ങൾക്കിടയിൽ ടാപ്പ് ചെയ്യുക, പിന്നെ ഒരു ഓപ്പറേറ്റർ ടാപ്പ് ചെയ്ത് അവിടെ ചേർക്കുക (അല്ലെങ്കിൽ ഓപ്പറേറ്റർ വരിയിലേക്ക് വലിച്ചിടുക).';

  @override
  String get verify => 'പരിശോധിക്കുക';

  @override
  String get skip => 'ഒഴിവാക്കുക';

  @override
  String get nextPlate => 'അടുത്ത പ്ലേറ്റ്';

  @override
  String get clear => 'എല്ലാം മായ്ക്കുക';

  @override
  String get deleteOperator => 'മായ്ക്കുക';

  @override
  String get moveLeft => 'ഇടത്തേക്ക് നീക്കുക';

  @override
  String get moveRight => 'വലത്തേക്ക് നീക്കുക';

  @override
  String get removeOperator => 'കീപാഡിലേക്ക് തിരികെ വെക്കുക';

  @override
  String get soundOn => 'ശബ്ദം ഓൺ';

  @override
  String get soundOff => 'ശബ്ദം ഓഫ്';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'ശരി! +$points പോയിന്റ്',
      one: 'ശരി! +$points പോയിന്റ്',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'ഇരുവശവും വ്യത്യസ്തം: $left ≠ $right';
  }

  @override
  String get saveError => 'ക്ലൗഡിൽ സേവ് ചെയ്യാനായില്ല. കണക്ഷൻ പരിശോധിക്കുക.';

  @override
  String get errEmptySide =>
      'സമചിഹ്നത്തിന്റെ ഓരോ വശത്തും കുറഞ്ഞത് ഒരു അക്കം വേണം.';

  @override
  String get errMissingOperator =>
      'രണ്ട് മൂല്യങ്ങൾക്കിടയിൽ ഒരു ഓപ്പറേറ്റർ കുറവാണ് (അക്കങ്ങൾ ചേർത്തെഴുതാനാവില്ല).';

  @override
  String get errMissingOperand =>
      'പ്രവർത്തിക്കാൻ ഒന്നുമില്ലാത്ത ഒരു ഓപ്പറേറ്റർ ഉണ്ട്.';

  @override
  String errUnbalanced(String symbol) {
    return '$symbol ചിഹ്നത്തിന് ജോടി ഇല്ല.';
  }

  @override
  String get errUnexpected => 'വ്യഞ്ജകം പൂർണ്ണമല്ല.';

  @override
  String get errDivisionByZero => 'പൂജ്യം കൊണ്ടുള്ള ഹരണം.';

  @override
  String get errNonIntegerDivision => 'ഈ നിലയിൽ ഹരണഫലം പൂർണ്ണസംഖ്യ ആയിരിക്കണം.';

  @override
  String get errNegativeRoot => 'ന്യൂനസംഖ്യയ്ക്ക് യഥാർത്ഥ വർഗമൂലം ഇല്ല.';

  @override
  String get errInvalidFactorial =>
      'ഫാക്ടോറിയൽ 0 മുതൽ 17 വരെയുള്ള പൂർണ്ണസംഖ്യകൾക്ക് മാത്രം.';

  @override
  String get errInvalidPower => 'ഈ ഘാതത്തിന് യഥാർത്ഥ ഫലം ഇല്ല.';

  @override
  String get errOverflow => 'ഫലം വളരെ വലുതാണ്.';

  @override
  String errNotAllowed(String symbol) {
    return 'ഈ നിലയിൽ $symbol ഓപ്പറേറ്റർ അനുവദനീയമല്ല.';
  }

  @override
  String get skipDialogTitle => 'പ്ലേറ്റ് ഒഴിവാക്കി';

  @override
  String get skipSolutionIntro => 'സാധ്യമായ ഒരു ഉത്തരം:';

  @override
  String get continueLabel => 'തുടരുക';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get loadingPlate => 'പ്ലേറ്റ് തിരഞ്ഞെടുക്കുന്നു…';

  @override
  String get loadingData => 'ലോഡ് ചെയ്യുന്നു…';

  @override
  String get loadError => 'നിങ്ങളുടെ ഡാറ്റ ക്ലൗഡിൽ നിന്ന് ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get allSolved => 'ഈ നിലയിലെ എല്ലാ പ്ലേറ്റുകളും നിങ്ങൾ പൂർത്തിയാക്കി!';

  @override
  String get scoreLabel => 'പോയിന്റുകൾ';

  @override
  String get solvedLabel => 'പരിഹരിച്ചവ';

  @override
  String get skippedLabel => 'ഒഴിവാക്കിയവ';

  @override
  String get progressTitle => 'പുരോഗതി';

  @override
  String get solvedPlatesTitle => 'പരിഹരിച്ച പ്ലേറ്റുകൾ';

  @override
  String get noSolvedYet =>
      'ഇതുവരെ ഒരു പ്ലേറ്റും പരിഹരിച്ചിട്ടില്ല. കളിച്ചു തുടങ്ങൂ!';

  @override
  String get rankingTitle => 'റാങ്കിംഗ്';

  @override
  String get rankingEmpty => 'ഇതുവരെ സ്കോറുകളില്ല.';

  @override
  String get rankingYou => 'നിങ്ങൾ';

  @override
  String get anonymousPlayer => 'കളിക്കാരൻ';

  @override
  String get refresh => 'പുതുക്കുക';

  @override
  String get settingsTitle => 'ക്രമീകരണങ്ങൾ';

  @override
  String get appearanceSection => 'രൂപം';

  @override
  String get themeMode => 'തീം';

  @override
  String get themeSystem => 'സിസ്റ്റം';

  @override
  String get themeLight => 'ഇളം';

  @override
  String get themeDark => 'ഇരുണ്ട';

  @override
  String get fontSize => 'അക്ഷര വലുപ്പം';

  @override
  String get fontFamily => 'ഫോണ്ട്';

  @override
  String get fontPreview => 'മുൻകാഴ്ച: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'തീം നിറം';

  @override
  String get customColor => 'സ്വന്തം നിറം';

  @override
  String get presetThemes => 'തയ്യാറായ തീമുകൾ';

  @override
  String get presetOcean => 'സമുദ്രം';

  @override
  String get presetForest => 'കാട്';

  @override
  String get presetSunset => 'സൂര്യാസ്തമയം';

  @override
  String get presetLavender => 'ലാവെൻഡർ';

  @override
  String get presetGraphite => 'ഗ്രാഫൈറ്റ്';

  @override
  String get soundSection => 'ശബ്ദം';

  @override
  String get soundEffects => 'ശബ്ദ ഇഫക്റ്റുകൾ';

  @override
  String get soundEffectsSubtitle => 'സ്വതവേ ഓഫ്';

  @override
  String get languageSection => 'ഭാഷ';

  @override
  String get accountSection => 'അക്കൗണ്ട്';

  @override
  String signedInAs(String email) {
    return '$email ആയി സൈൻ ഇൻ ചെയ്തു';
  }

  @override
  String get signOut => 'സൈൻ ഔട്ട്';

  @override
  String get manageAccount => 'അക്കൗണ്ട് കൈകാര്യം ചെയ്യുക';

  @override
  String get chooseAvatar => 'നിങ്ങളുടെ അവതാർ തിരഞ്ഞെടുക്കുക';

  @override
  String avatarLabel(int number) {
    return 'അവതാർ $number';
  }

  @override
  String get avatarSaveFailed =>
      'ക്ലൗഡിൽ സേവ് ചെയ്യാനായില്ല. അവതാർ ഈ ഉപകരണത്തിൽ മാത്രം സേവ് ചെയ്തു.';

  @override
  String get resetSettings => 'ഡിഫോൾട്ട് പുനഃസ്ഥാപിക്കുക';

  @override
  String get helpTitle => 'എങ്ങനെ കളിക്കാം';

  @override
  String get helpGoalTitle => 'ലക്ഷ്യം';

  @override
  String get helpGoal =>
      'ഓരോ പ്ലേറ്റിലും 4 അക്കങ്ങളുണ്ട്. അവയുടെ ക്രമം മാറ്റാതെ ഓപ്പറേറ്ററുകൾ ചേർത്ത് = ചിഹ്നം വെച്ച് ശരിയായ സമവാക്യം ഉണ്ടാക്കുക. ഉദാഹരണം: 8131 ഉപയോഗിച്ച് √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'ഉണ്ടാക്കുന്ന വിധം';

  @override
  String get helpHow =>
      'വരിയിലെ ഒരു കഷണം ടാപ്പ് ചെയ്താൽ കർസർ (നിറമുള്ള വര) ടാപ്പ് ചെയ്ത വശത്തേക്ക് വരും; പിന്നെ കീപാഡിലെ ഒരു ഓപ്പറേറ്റർ ടാപ്പ് ചെയ്ത് അവിടെ ചേർക്കുക. കർസർ മുന്നോട്ട് നീങ്ങുന്നതിനാൽ തുടർച്ചയായി പലതും ചേർക്കാം. ⌫ മായ്ക്കുക കർസറിന്റെ ഇടതുവശത്തെ ഓപ്പറേറ്റർ നീക്കും, എല്ലാം മായ്ക്കുക എല്ലാം നീക്കും. വലിച്ചിടാനും കഴിയും: രണ്ട് കഷണങ്ങൾക്കിടയിൽ ഓപ്പറേറ്റർ ഇടുക, = വലിച്ച് നീക്കുക, അല്ലെങ്കിൽ ഓപ്പറേറ്റർ വരിക്ക് പുറത്തേക്ക് വലിച്ച് നീക്കം ചെയ്യുക.';

  @override
  String get helpScaleTitle => 'ത്രാസ്';

  @override
  String get helpScale =>
      'ത്രാസ് ഓരോ വശത്തിന്റെയും മൂല്യം കാണിക്കുന്നു. തുലനം ആയാൽ സമവാക്യം ശരി: പോയിന്റ് നേടാൻ പരിശോധിക്കുക ടാപ്പ് ചെയ്യുക.';

  @override
  String get helpRulesTitle => 'നിയമങ്ങൾ';

  @override
  String get helpRules =>
      'അക്കങ്ങൾ ചേർത്തെഴുതാനാവില്ല (1 ഉം 2 ഉം ചേർന്ന് 12 ആവില്ല), എല്ലാം ഉപയോഗിക്കണം. എളുപ്പം നിലയിൽ മാത്രമേ പൂർണ്ണസംഖ്യയല്ലാത്ത ഹരണഫലം അനുവദിക്കൂ.';

  @override
  String get helpOrderTitle => 'ക്രിയകളുടെ ക്രമം';

  @override
  String get helpOrder =>
      '* ഉം / ഉം ആദ്യം, + ഉം − ഉം പിന്നീട്. സംഖ്യയ്ക്ക് മുന്നിലെ √, ∛, − തൊട്ടുപിന്നാലെയുള്ള സംഖ്യയ്ക്ക് (അല്ലെങ്കിൽ ബ്രാക്കറ്റിന്) മാത്രം ബാധകം: −3**2 = (−3)**2 = 9, √9! = (√9)! = 6. ! തൊട്ടുമുമ്പുള്ള സംഖ്യയ്ക്ക് (അല്ലെങ്കിൽ ബ്രാക്കറ്റിന്) മാത്രം ബാധകം: 2*3! = 2*(3!) = 12. ക്രമം മാറ്റാൻ ബ്രാക്കറ്റ് ഉപയോഗിക്കുക: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'ഒഴിവാക്കൽ';

  @override
  String get helpSkip =>
      'പ്ലേറ്റ് വളരെ കഠിനമാണോ? ഒഴിവാക്കുക ടാപ്പ് ചെയ്ത് സാധ്യമായ ഒരു ഉത്തരം കാണുകയും മറ്റൊരു പ്ലേറ്റ് നേടുകയും ചെയ്യുക. പരിഹരിച്ച പ്ലേറ്റുകൾ വീണ്ടും വരില്ല.';

  @override
  String get helpLevelsTitle => 'നിലകൾ';

  @override
  String get helpKeyboardTitle => 'കീബോർഡ്';

  @override
  String get helpKeyboard =>
      'കമ്പ്യൂട്ടറിൽ ഓപ്പറേറ്ററുകൾ ടൈപ്പ് ചെയ്യുക: + - * (അല്ലെങ്കിൽ x) / ( ) ! ^ (ഘാതം) | (കേവല മൂല്യം), r (√), c (∛), [ ] (താഴേക്ക് റൗണ്ട്), ചുരുൾ ബ്രാക്കറ്റുകൾ (മുകളിലേക്ക് റൗണ്ട്). Backspace മായ്ക്കുന്നു, ആരോ കീകൾ കർസർ നീക്കുന്നു, Enter സമവാക്യം പരിശോധിക്കുന്നു (ശരിയായ ഉത്തരത്തിന് ശേഷം അടുത്ത പ്ലേറ്റിലേക്ക് പോകുന്നു).';

  @override
  String get opSqrt => 'വർഗമൂലം';

  @override
  String get opCbrt => 'ഘനമൂലം';

  @override
  String get opFact => 'ഫാക്ടോറിയൽ';

  @override
  String get opPow => 'ഘാതം';

  @override
  String get opAbs => 'കേവല മൂല്യം';

  @override
  String get opFloor => 'താഴേക്ക് റൗണ്ട്';

  @override
  String get opCeil => 'മുകളിലേക്ക് റൗണ്ട്';

  @override
  String get modeLabel => 'കളി മോഡ്';

  @override
  String get modeRandom => 'ക്രമരഹിതം';

  @override
  String get modeSpecific => 'നിശ്ചിതം';

  @override
  String get modeAdventure => 'സാഹസം';

  @override
  String get correctRepeated =>
      'ശരി! ഈ പ്ലേറ്റ് മുമ്പ് പരിഹരിച്ചതിനാൽ പോയിന്റ് ഇല്ല.';

  @override
  String get specificTitle => 'പ്ലേറ്റ് തിരഞ്ഞെടുക്കുക';

  @override
  String get specificPrompt =>
      'പരിഹരിക്കേണ്ട പ്ലേറ്റിലെ 4 അക്കങ്ങൾ ടൈപ്പ് ചെയ്യുക.';

  @override
  String get specificField => 'പ്ലേറ്റ് അക്കങ്ങൾ';

  @override
  String get specificPlay => 'കളിക്കുക';

  @override
  String get specificInvalid => 'കൃത്യം 4 അക്കങ്ങൾ ടൈപ്പ് ചെയ്യുക.';

  @override
  String specificUnsolvable(String level) {
    return 'ഈ പ്ലേറ്റിന് $level നിലയിൽ ഉത്തരമില്ല. മറ്റൊരു നിലയോ പ്ലേറ്റോ ശ്രമിക്കുക.';
  }

  @override
  String get specificAlreadySolved =>
      'ഈ പ്ലേറ്റ് നിങ്ങൾ മുമ്പേ പരിഹരിച്ചു: വീണ്ടും കളിക്കാം, പക്ഷേ പോയിന്റ് ഇല്ല.';

  @override
  String get changePlate => 'പ്ലേറ്റ് മാറ്റുക';

  @override
  String get moneyLabel => 'നാണയങ്ങൾ';

  @override
  String get adventureSolvedLabel => 'പ്ലേറ്റുകൾ';

  @override
  String get adventurePotLabel => 'സമ്മാനം';

  @override
  String get adventureIntroTitle => 'സാഹസ മോഡ്';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return '$money നാണയങ്ങളും + − × ÷, ബ്രാക്കറ്റുകൾ എന്നിവയും മാത്രം കൊണ്ട് തുടങ്ങുന്നു. ഓരോ ശരിയുത്തരത്തിനും നാണയങ്ങൾ കിട്ടും; വേഗം കൂടുന്തോറും സമ്മാനം വലുതാകും. തെറ്റായ പരിശോധനയ്ക്ക് $penalty, ഒഴിവാക്കലിന് $skip ചെലവാകും. എളുപ്പമാക്കാൻ ഉയർന്ന ഓപ്പറേറ്ററുകൾ വാങ്ങുക. നാണയങ്ങൾ തീർന്നാൽ സാഹസം അവസാനിക്കും.';
  }

  @override
  String get adventureStart => 'സാഹസം തുടങ്ങുക';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'മികച്ചത്: $count പ്ലേറ്റുകൾ',
      one: 'മികച്ചത്: $count പ്ലേറ്റ്',
      zero: 'മികച്ചത്: പ്ലേറ്റുകളില്ല',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: പൂട്ടിയത്, വില $price നാണയങ്ങൾ';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '$symbol വാങ്ങണോ?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'വില $price നാണയങ്ങൾ; ഈ സാഹസം തീരുന്നതുവരെ തുറന്നിരിക്കും. നിങ്ങളുടെ കൈയിൽ $money ഉണ്ട്.';
  }

  @override
  String get adventureBuy => 'വാങ്ങുക';

  @override
  String adventureCantAfford(int missing) {
    return 'നാണയങ്ങൾ മതിയാവില്ല: ഇനിയും $missing വേണം.';
  }

  @override
  String rewardMessage(int coins) {
    return 'ശരി! +$coins നാണയങ്ങൾ';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins നാണയങ്ങൾ';
  }

  @override
  String adventureSkip(int cost) {
    return 'ഒഴിവാക്കുക (−$cost)';
  }

  @override
  String get adventureGiveUp => 'പിന്മാറുക';

  @override
  String get adventureGiveUpTitle => 'സാഹസം ഉപേക്ഷിക്കണോ?';

  @override
  String get adventureGiveUpBody =>
      'സാഹസം ഇപ്പോൾ അവസാനിക്കും; പരിഹരിച്ച പ്ലേറ്റുകൾ നിങ്ങളുടെ മികച്ച റെക്കോർഡിൽ കണക്കാക്കും.';

  @override
  String get adventureOverTitle => 'സാഹസം അവസാനിച്ചു';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'നിങ്ങൾ $count പ്ലേറ്റുകൾ പരിഹരിച്ചു.',
      one: 'നിങ്ങൾ $count പ്ലേറ്റ് പരിഹരിച്ചു.',
      zero: 'ഒരു പ്ലേറ്റും പരിഹരിച്ചില്ല.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'പുതിയ റെക്കോർഡ്!';

  @override
  String get adventureRestart => 'പുതിയ സാഹസം';

  @override
  String get statAdventureBest => 'സാഹസത്തിലെ മികച്ചത്';

  @override
  String get helpModesTitle => 'മോഡുകൾ';

  @override
  String get helpModes =>
      'ക്രമരഹിതം: നിങ്ങൾ ഇതുവരെ പരിഹരിക്കാത്ത പ്ലേറ്റുകളിൽ നിന്ന് തിരഞ്ഞെടുക്കുന്നു. തിരഞ്ഞെടുത്തത്: പരിഹരിക്കേണ്ട പ്ലേറ്റ് നിങ്ങൾ ടൈപ്പ് ചെയ്യുന്നു. സാഹസം: നാണയങ്ങളും അടിസ്ഥാന ഓപ്പറേറ്ററുകളുമായി തുടങ്ങുക, പരിഹരിച്ച് നാണയം നേടുക, തെറ്റിനോ ഒഴിവാക്കലിനോ നഷ്ടപ്പെടും, ഉയർന്ന ഓപ്പറേറ്ററുകൾ വാങ്ങാം; നാണയങ്ങൾ തീർന്നാൽ കളി കഴിഞ്ഞു.';

  @override
  String get difficultyLabel => 'പ്ലേറ്റിന്റെ കാഠിന്യം';

  @override
  String get difficultyShort => 'പ്ലേറ്റ്';

  @override
  String get difficultyAny => 'ഏതും';

  @override
  String get difficultyEasy => 'എളുപ്പം';

  @override
  String get difficultyIntermediate => 'ഇടത്തരം';

  @override
  String get difficultyHard => 'കഠിനം';

  @override
  String get difficultyVeryHard => 'വളരെ കഠിനം';

  @override
  String get difficultyHardest => 'അതികഠിനം';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'ബോണസ് +$bonus',
      zero: 'ബോണസ് ഇല്ല',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return '$level നിലയിൽ ഉത്തരമുള്ള $difficulty കാഠിന്യത്തിലുള്ള പ്ലേറ്റുകൾ ഇനിയില്ല. മറ്റൊരു കാഠിന്യമോ നിലയോ തിരഞ്ഞെടുക്കുക.';
  }

  @override
  String get helpDifficultyTitle => 'പ്ലേറ്റിന്റെ കാഠിന്യം';

  @override
  String get helpDifficulty =>
      'ഉപയോഗിക്കാവുന്ന ഓപ്പറേറ്ററുകൾ നിശ്ചയിക്കുന്ന നിലയ്ക്ക് പുറമേ, ഉത്തരം കണ്ടെത്താൻ എത്ര പ്രയാസമാണ് എന്നതനുസരിച്ച് ഓരോ പ്ലേറ്റിനും ഒരു കാഠിന്യമുണ്ട്: എളുപ്പം, ഇടത്തരം, കഠിനം, വളരെ കഠിനം അല്ലെങ്കിൽ അതികഠിനം. പ്ലേറ്റിനടുത്തുള്ള ബാഡ്ജ് അതിന്റെ കാഠിന്യം കാണിക്കുന്നു; ക്രമരഹിത മോഡിൽ വരുന്ന പ്ലേറ്റുകളുടെ കാഠിന്യം നിങ്ങൾക്ക് തിരഞ്ഞെടുക്കാം. കഠിനമായ പ്ലേറ്റുകൾക്ക് അധിക പോയിന്റ്: ഇടത്തരം +1, കഠിനം +2, വളരെ കഠിനം +3, അതികഠിനം +5.';
}
