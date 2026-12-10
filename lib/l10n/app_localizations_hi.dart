// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline => 'नंबर प्लेट के चार अंकों से एक सही समीकरण बनाइए।';

  @override
  String get groupMembersTitle => 'समूह के सदस्य';

  @override
  String get languageLabel => 'भाषा';

  @override
  String get navGame => 'खेल';

  @override
  String get navProgress => 'प्रगति';

  @override
  String get navHelp => 'सहायता';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get levelLabel => 'स्तर';

  @override
  String get levelEasy => 'आसान';

  @override
  String get levelIntermediate => 'मध्यम';

  @override
  String get levelAdvanced => 'उन्नत';

  @override
  String get levelHard => 'कठिन';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'हर प्लेट पर $points अंक',
      one: 'हर प्लेट पर $points अंक',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'ब्राज़ील';

  @override
  String get leftSide => 'बायाँ पक्ष';

  @override
  String get rightSide => 'दायाँ पक्ष';

  @override
  String get formulaLabel => 'सूत्र';

  @override
  String get operatorsLabel => 'संक्रियाएँ';

  @override
  String get editHint =>
      'कर्सर रखने के लिए टुकड़ों के बीच टैप करें, फिर किसी संक्रिया पर टैप करके उसे वहाँ डालें (या संक्रिया को पंक्ति तक खींचें)।';

  @override
  String get verify => 'जाँचें';

  @override
  String get skip => 'छोड़ें';

  @override
  String get nextPlate => 'अगली प्लेट';

  @override
  String get clear => 'सब साफ़ करें';

  @override
  String get deleteOperator => 'मिटाएँ';

  @override
  String get moveLeft => 'बाएँ ले जाएँ';

  @override
  String get moveRight => 'दाएँ ले जाएँ';

  @override
  String get removeOperator => 'कीपैड में वापस रखें';

  @override
  String get soundOn => 'आवाज़ चालू';

  @override
  String get soundOff => 'आवाज़ बंद';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'सही! +$points अंक',
      one: 'सही! +$points अंक',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'दोनों पक्ष अलग हैं: $left ≠ $right';
  }

  @override
  String get saveError => 'क्लाउड में सहेजा नहीं जा सका। अपना कनेक्शन जाँचें।';

  @override
  String get errEmptySide =>
      'बराबर के चिह्न के हर ओर कम से कम एक अंक होना चाहिए।';

  @override
  String get errMissingOperator =>
      'दो मानों के बीच संक्रिया नहीं है (अंकों को जोड़ा नहीं जा सकता)।';

  @override
  String get errMissingOperand =>
      'एक संक्रिया है जिसके पास काम करने को कुछ नहीं।';

  @override
  String errUnbalanced(String symbol) {
    return 'चिह्न $symbol का जोड़ा नहीं है।';
  }

  @override
  String get errUnexpected => 'व्यंजक अधूरा है।';

  @override
  String get errDivisionByZero => 'शून्य से भाग।';

  @override
  String get errNonIntegerDivision =>
      'इस स्तर पर भाग का परिणाम पूर्णांक होना चाहिए।';

  @override
  String get errNegativeRoot =>
      'ऋणात्मक संख्या का कोई वास्तविक वर्गमूल नहीं होता।';

  @override
  String get errInvalidFactorial =>
      'क्रमगुणित केवल 0 से 17 तक के पूर्णांकों के लिए है।';

  @override
  String get errInvalidPower => 'इस घात का कोई वास्तविक परिणाम नहीं है।';

  @override
  String get errOverflow => 'परिणाम बहुत बड़ा है।';

  @override
  String errNotAllowed(String symbol) {
    return 'इस स्तर पर संक्रिया $symbol की अनुमति नहीं है।';
  }

  @override
  String get skipDialogTitle => 'प्लेट छोड़ी गई';

  @override
  String get skipSolutionIntro => 'एक संभावित हल यह था:';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get close => 'बंद करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get loadingPlate => 'प्लेट निकाली जा रही है…';

  @override
  String get loadingData => 'लोड हो रहा है…';

  @override
  String get loadError => 'आपका डेटा क्लाउड से लोड नहीं हो सका।';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get allSolved => 'आपने इस स्तर की सभी प्लेटें हल कर लीं!';

  @override
  String get scoreLabel => 'अंक';

  @override
  String get solvedLabel => 'हल की गईं';

  @override
  String get skippedLabel => 'छोड़ी गईं';

  @override
  String get progressTitle => 'प्रगति';

  @override
  String get solvedPlatesTitle => 'हल की गई प्लेटें';

  @override
  String get noSolvedYet => 'अभी कोई प्लेट हल नहीं हुई। चलिए खेलें!';

  @override
  String get rankingTitle => 'रैंकिंग';

  @override
  String get rankingEmpty => 'अभी कोई स्कोर नहीं।';

  @override
  String get rankingYou => 'आप';

  @override
  String get anonymousPlayer => 'खिलाड़ी';

  @override
  String get refresh => 'रीफ़्रेश करें';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get appearanceSection => 'रूप';

  @override
  String get themeMode => 'थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'हल्की';

  @override
  String get themeDark => 'गहरी';

  @override
  String get fontSize => 'फ़ॉन्ट का आकार';

  @override
  String get fontFamily => 'फ़ॉन्ट';

  @override
  String get fontPreview => 'पूर्वावलोकन: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'थीम का रंग';

  @override
  String get customColor => 'अपना रंग';

  @override
  String get presetThemes => 'तैयार थीम';

  @override
  String get presetOcean => 'सागर';

  @override
  String get presetForest => 'वन';

  @override
  String get presetSunset => 'सूर्यास्त';

  @override
  String get presetLavender => 'लैवेंडर';

  @override
  String get presetGraphite => 'ग्रेफ़ाइट';

  @override
  String get soundSection => 'आवाज़';

  @override
  String get soundEffects => 'ध्वनि प्रभाव';

  @override
  String get soundEffectsSubtitle => 'शुरू में बंद';

  @override
  String get languageSection => 'भाषा';

  @override
  String get accountSection => 'खाता';

  @override
  String signedInAs(String email) {
    return '$email के रूप में साइन इन';
  }

  @override
  String get signOut => 'साइन आउट';

  @override
  String get manageAccount => 'खाता प्रबंधित करें';

  @override
  String get chooseAvatar => 'अपना अवतार चुनें';

  @override
  String avatarLabel(int number) {
    return 'अवतार $number';
  }

  @override
  String get avatarSaveFailed =>
      'क्लाउड में सहेजा नहीं जा सका। अवतार सिर्फ़ इस डिवाइस पर सहेजा गया।';

  @override
  String get resetSettings => 'डिफ़ॉल्ट बहाल करें';

  @override
  String get helpTitle => 'कैसे खेलें';

  @override
  String get helpGoalTitle => 'लक्ष्य';

  @override
  String get helpGoal =>
      'हर प्लेट में 4 अंक होते हैं। उनका क्रम बदले बिना संक्रियाएँ डालें और = का चिह्न रखकर सही समीकरण बनाएँ। उदाहरण: 8131 से √(8 + 1) = 3 ** 1।';

  @override
  String get helpHowTitle => 'बनाना';

  @override
  String get helpHow =>
      'पंक्ति के किसी टुकड़े पर टैप करें ताकि कर्सर (रंगीन रेखा) उसी ओर आ जाए, फिर कीपैड की किसी संक्रिया पर टैप करके उसे वहाँ डालें; कर्सर आगे बढ़ता है, इसलिए आप कई संक्रियाएँ लगातार डाल सकते हैं। ⌫ मिटाएँ कर्सर के बाईं ओर की संक्रिया हटाता है और सब साफ़ करें सभी हटा देता है। आप खींच भी सकते हैं: संक्रिया को दो टुकड़ों के बीच छोड़ें, = को खींचकर हिलाएँ, या संक्रिया को पंक्ति से बाहर खींचकर हटाएँ।';

  @override
  String get helpScaleTitle => 'तराज़ू';

  @override
  String get helpScale =>
      'तराज़ू हर पक्ष का मान दिखाता है। संतुलित होने पर समीकरण सही है: अंक पाने के लिए जाँचें पर टैप करें।';

  @override
  String get helpRulesTitle => 'नियम';

  @override
  String get helpRules =>
      'अंकों को जोड़ा नहीं जा सकता (1 और 2 से 12 नहीं बनता) और सभी का उपयोग ज़रूरी है। केवल आसान स्तर पर अपूर्णांक परिणाम वाले भाग की अनुमति है।';

  @override
  String get helpOrderTitle => 'संक्रियाओं का क्रम';

  @override
  String get helpOrder =>
      '* और / पहले, + और − बाद में होते हैं। संख्या के आगे लगा √, ∛ या − केवल ठीक बाद वाली संख्या (या कोष्ठक) पर लागू होता है: −3**2 = (−3)**2 = 9 और √9! = (√9)! = 6। ! केवल ठीक पहले वाली संख्या (या कोष्ठक) पर लागू होता है: 2*3! = 2*(3!) = 12। क्रम बदलने के लिए कोष्ठक लगाएँ: −(3**2) = −9।';

  @override
  String get helpSkipTitle => 'छोड़ना';

  @override
  String get helpSkip =>
      'प्लेट बहुत कठिन है? छोड़ें पर टैप करें, एक संभावित हल देखें और दूसरी प्लेट पाएँ। हल की गई प्लेटें दोबारा नहीं आतीं।';

  @override
  String get helpLevelsTitle => 'स्तर';

  @override
  String get helpKeyboardTitle => 'कीबोर्ड';

  @override
  String get helpKeyboard =>
      'कंप्यूटर पर संक्रियाएँ टाइप करें: + - * (या x) / ( ) ! ^ (घात) | (निरपेक्ष मान), r (√), c (∛), [ ] (नीचे की ओर पूर्णांकन) और धनु कोष्ठक (ऊपर की ओर पूर्णांकन)। Backspace मिटाता है, तीर कुंजियाँ कर्सर हिलाती हैं और Enter समीकरण जाँचता है (और सही उत्तर के बाद अगली प्लेट पर जाता है)।';

  @override
  String get opSqrt => 'वर्गमूल';

  @override
  String get opCbrt => 'घनमूल';

  @override
  String get opFact => 'क्रमगुणित';

  @override
  String get opPow => 'घात';

  @override
  String get opAbs => 'निरपेक्ष मान';

  @override
  String get opFloor => 'नीचे की ओर पूर्णांकन';

  @override
  String get opCeil => 'ऊपर की ओर पूर्णांकन';

  @override
  String get modeLabel => 'खेल मोड';

  @override
  String get modeRandom => 'यादृच्छिक';

  @override
  String get modeSpecific => 'चुनी हुई';

  @override
  String get modeAdventure => 'रोमांच';

  @override
  String get correctRepeated =>
      'सही! यह प्लेट आप पहले हल कर चुके हैं, इसलिए कोई अंक नहीं।';

  @override
  String get specificTitle => 'प्लेट चुनें';

  @override
  String get specificPrompt => 'जिस प्लेट को हल करना है उसके 4 अंक टाइप करें।';

  @override
  String get specificField => 'प्लेट के अंक';

  @override
  String get specificPlay => 'खेलें';

  @override
  String get specificInvalid => 'ठीक 4 अंक टाइप करें।';

  @override
  String specificUnsolvable(String level) {
    return 'इस प्लेट का $level स्तर पर कोई हल नहीं है। कोई और स्तर या प्लेट आज़माएँ।';
  }

  @override
  String get specificAlreadySolved =>
      'यह प्लेट आप पहले हल कर चुके हैं: फिर खेल सकते हैं, पर अंक नहीं मिलेंगे।';

  @override
  String get changePlate => 'प्लेट बदलें';

  @override
  String get moneyLabel => 'सिक्के';

  @override
  String get adventureSolvedLabel => 'प्लेटें';

  @override
  String get adventurePotLabel => 'इनाम';

  @override
  String get adventureIntroTitle => 'रोमांच मोड';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'आप $money सिक्कों और केवल + − × ÷ व कोष्ठकों के साथ शुरू करते हैं। हर सही उत्तर पर सिक्के मिलते हैं, और जितनी जल्दी, उतना बड़ा इनाम। गलत जाँच की कीमत $penalty और छोड़ने की $skip है। आसानी के लिए उन्नत संक्रियाएँ खरीदें। सिक्के खत्म तो रोमांच खत्म।';
  }

  @override
  String get adventureStart => 'रोमांच शुरू करें';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सर्वश्रेष्ठ: $count प्लेटें',
      one: 'सर्वश्रेष्ठ: $count प्लेट',
      zero: 'सर्वश्रेष्ठ: कोई प्लेट नहीं',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: बंद, कीमत $price सिक्के';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '$symbol खरीदें?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'कीमत $price सिक्के है और यह इस रोमांच के अंत तक खुला रहेगा। आपके पास $money हैं।';
  }

  @override
  String get adventureBuy => 'खरीदें';

  @override
  String adventureCantAfford(int missing) {
    return 'सिक्के पर्याप्त नहीं: $missing कम हैं।';
  }

  @override
  String rewardMessage(int coins) {
    return 'सही! +$coins सिक्के';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins सिक्के';
  }

  @override
  String adventureSkip(int cost) {
    return 'छोड़ें (−$cost)';
  }

  @override
  String get adventureGiveUp => 'हार मानें';

  @override
  String get adventureGiveUpTitle => 'रोमांच छोड़ दें?';

  @override
  String get adventureGiveUpBody =>
      'रोमांच अभी खत्म होगा; हल की गई प्लेटें आपके सर्वश्रेष्ठ में गिनी जाएँगी।';

  @override
  String get adventureOverTitle => 'रोमांच खत्म';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपने $count प्लेटें हल कीं।',
      one: 'आपने $count प्लेट हल की।',
      zero: 'कोई प्लेट हल नहीं हुई।',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'नया रिकॉर्ड!';

  @override
  String get adventureRestart => 'नया रोमांच';

  @override
  String get statAdventureBest => 'रोमांच का सर्वश्रेष्ठ';

  @override
  String get helpModesTitle => 'मोड';

  @override
  String get helpModes =>
      'यादृच्छिक: प्लेटें उनमें से निकाली जाती हैं जो आपने अभी हल नहीं कीं। चुनी हुई: आप वह प्लेट टाइप करते हैं जिसे हल करना है। रोमांच: सिक्कों और बुनियादी संक्रियाओं से शुरू करें, हल करके सिक्के कमाएँ, गलती या छोड़ने पर खोएँ और उन्नत संक्रियाएँ खरीदें; सिक्के खत्म तो खेल खत्म।';

  @override
  String get difficultyLabel => 'प्लेट की कठिनाई';

  @override
  String get difficultyShort => 'प्लेट';

  @override
  String get difficultyAny => 'कोई भी';

  @override
  String get difficultyEasy => 'आसान';

  @override
  String get difficultyIntermediate => 'मध्यम';

  @override
  String get difficultyHard => 'कठिन';

  @override
  String get difficultyVeryHard => 'बहुत कठिन';

  @override
  String get difficultyHardest => 'चरम';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'बोनस +$bonus',
      zero: 'कोई बोनस नहीं',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return '$level स्तर पर हल वाली $difficulty कठिनाई की और प्लेटें नहीं हैं। कोई दूसरी कठिनाई या स्तर चुनें।';
  }

  @override
  String get helpDifficultyTitle => 'प्लेट की कठिनाई';

  @override
  String get helpDifficulty =>
      'स्तर के अलावा, जो तय करता है कि कौन-सी संक्रियाएँ चलेंगी, हर प्लेट की एक कठिनाई होती है कि उसका हल ढूँढना कितना मुश्किल है: आसान, मध्यम, कठिन, बहुत कठिन या चरम। प्लेट के पास का बैज उसकी कठिनाई दिखाता है, और यादृच्छिक मोड में आप निकलने वाली प्लेटों की कठिनाई चुन सकते हैं। कठिन प्लेटों पर अतिरिक्त अंक मिलते हैं: मध्यम +1, कठिन +2, बहुत कठिन +3 और चरम +5।';
}
