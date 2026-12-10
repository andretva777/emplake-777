// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'Plakadaki dört rakamı kullanarak doğru bir eşitlik kur.';

  @override
  String get groupMembersTitle => 'Grup üyeleri';

  @override
  String get languageLabel => 'Dil';

  @override
  String get navGame => 'Oyun';

  @override
  String get navProgress => 'İlerleme';

  @override
  String get navHelp => 'Yardım';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get levelLabel => 'Seviye';

  @override
  String get levelEasy => 'Kolay';

  @override
  String get levelIntermediate => 'Orta';

  @override
  String get levelAdvanced => 'İleri';

  @override
  String get levelHard => 'Zor';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Plaka başına $points puan',
      one: 'Plaka başına $points puan',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'BREZİLYA';

  @override
  String get leftSide => 'Sol taraf';

  @override
  String get rightSide => 'Sağ taraf';

  @override
  String get formulaLabel => 'Formül';

  @override
  String get operatorsLabel => 'Operatörler';

  @override
  String get editHint =>
      'İmleci yerleştirmek için parçaların arasına dokun, sonra oraya eklemek için bir operatöre dokun (ya da operatörü satıra sürükle).';

  @override
  String get verify => 'Kontrol et';

  @override
  String get skip => 'Atla';

  @override
  String get nextPlate => 'Sonraki plaka';

  @override
  String get clear => 'Temizle';

  @override
  String get deleteOperator => 'Sil';

  @override
  String get moveLeft => 'Sola taşı';

  @override
  String get moveRight => 'Sağa taşı';

  @override
  String get removeOperator => 'Tuş takımına geri koy';

  @override
  String get soundOn => 'Ses açık';

  @override
  String get soundOff => 'Ses kapalı';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Doğru! +$points puan',
      one: 'Doğru! +$points puan',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'İki taraf farklı: $left ≠ $right';
  }

  @override
  String get saveError => 'Buluta kaydedilemedi. Bağlantını kontrol et.';

  @override
  String get errEmptySide =>
      'Eşittir işaretinin her iki tarafında en az bir rakam olmalı.';

  @override
  String get errMissingOperator =>
      'İki değer arasında bir operatör eksik (rakamlar birleştirilemez).';

  @override
  String get errMissingOperand =>
      'Üzerinde işlem yapacağı bir şey olmayan bir operatör var.';

  @override
  String errUnbalanced(String symbol) {
    return '$symbol sembolünün eşi eksik.';
  }

  @override
  String get errUnexpected => 'İfade eksik.';

  @override
  String get errDivisionByZero => 'Sıfıra bölme.';

  @override
  String get errNonIntegerDivision =>
      'Bu seviyede bölmelerin sonucu tam sayı olmalı.';

  @override
  String get errNegativeRoot => 'Negatif bir sayının gerçek karekökü yoktur.';

  @override
  String get errInvalidFactorial =>
      'Faktöriyel yalnızca 0 ile 17 arasındaki tam sayılar içindir.';

  @override
  String get errInvalidPower => 'Bu üssün gerçek bir sonucu yok.';

  @override
  String get errOverflow => 'Sonuç çok büyük.';

  @override
  String errNotAllowed(String symbol) {
    return '$symbol operatörüne bu seviyede izin verilmiyor.';
  }

  @override
  String get skipDialogTitle => 'Plaka atlandı';

  @override
  String get skipSolutionIntro => 'Olası bir çözüm şuydu:';

  @override
  String get continueLabel => 'Devam et';

  @override
  String get close => 'Kapat';

  @override
  String get cancel => 'İptal';

  @override
  String get loadingPlate => 'Plaka çekiliyor…';

  @override
  String get loadingData => 'Yükleniyor…';

  @override
  String get loadError => 'Verilerin buluttan yüklenemedi.';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get allSolved => 'Bu seviyedeki tüm plakaları çözdün!';

  @override
  String get scoreLabel => 'Puan';

  @override
  String get solvedLabel => 'Çözülen';

  @override
  String get skippedLabel => 'Atlanan';

  @override
  String get progressTitle => 'İlerleme';

  @override
  String get solvedPlatesTitle => 'Çözülen plakalar';

  @override
  String get noSolvedYet => 'Henüz çözülen plaka yok. Haydi oyna!';

  @override
  String get rankingTitle => 'Sıralama';

  @override
  String get rankingEmpty => 'Henüz puan yok.';

  @override
  String get rankingYou => 'sen';

  @override
  String get anonymousPlayer => 'Oyuncu';

  @override
  String get refresh => 'Yenile';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get appearanceSection => 'Görünüm';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get fontSize => 'Yazı boyutu';

  @override
  String get fontFamily => 'Yazı tipi';

  @override
  String get fontPreview => 'Önizleme: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'Tema rengi';

  @override
  String get customColor => 'Özel renk';

  @override
  String get presetThemes => 'Hazır temalar';

  @override
  String get presetOcean => 'Okyanus';

  @override
  String get presetForest => 'Orman';

  @override
  String get presetSunset => 'Gün batımı';

  @override
  String get presetLavender => 'Lavanta';

  @override
  String get presetGraphite => 'Grafit';

  @override
  String get soundSection => 'Ses';

  @override
  String get soundEffects => 'Ses efektleri';

  @override
  String get soundEffectsSubtitle => 'Varsayılan olarak kapalı';

  @override
  String get languageSection => 'Dil';

  @override
  String get accountSection => 'Hesap';

  @override
  String signedInAs(String email) {
    return '$email olarak giriş yapıldı';
  }

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get manageAccount => 'Hesabı yönet';

  @override
  String get chooseAvatar => 'Avatarını seç';

  @override
  String avatarLabel(int number) {
    return 'Avatar $number';
  }

  @override
  String get avatarSaveFailed =>
      'Buluta kaydedilemedi. Avatar yalnızca bu cihazda kaydedildi.';

  @override
  String get resetSettings => 'Varsayılanları geri yükle';

  @override
  String get helpTitle => 'Nasıl oynanır';

  @override
  String get helpGoalTitle => 'Amaç';

  @override
  String get helpGoal =>
      'Her plakada 4 rakam vardır. Sıralarını değiştirmeden operatörler ekle ve = işaretini yerleştirerek doğru bir eşitlik kur. Örnek: 8131 ile √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'Kurma';

  @override
  String get helpHow =>
      'İmleci (renkli çizgi) dokunduğun tarafa koymak için satırdaki bir parçaya dokun, sonra oraya eklemek için tuş takımındaki bir operatöre dokun; imleç ilerler, böylece art arda birkaç tane ekleyebilirsin. ⌫ Sil imlecin solundaki operatörü, Temizle ise hepsini kaldırır. Sürükleyebilirsin de: bir operatörü iki parçanın arasına bırak, yerini değiştirmek için = işaretini sürükle ya da kaldırmak için bir operatörü satırın dışına sürükle.';

  @override
  String get helpScaleTitle => 'Terazi';

  @override
  String get helpScale =>
      'Terazi her tarafın değerini gösterir. Dengede olduğunda eşitlik doğrudur: puan almak için Kontrol et’e dokun.';

  @override
  String get helpRulesTitle => 'Kurallar';

  @override
  String get helpRules =>
      'Rakamlar birleştirilemez (1 ve 2, 12 olmaz) ve hepsi kullanılmalıdır. Yalnızca Kolay seviye tam sayı olmayan sonuçlu bölmeleri kabul eder.';

  @override
  String get helpOrderTitle => 'İşlem sırası';

  @override
  String get helpOrder =>
      '* ve /, + ve −’den önce yapılır. Bir sayının önündeki √, ∛ ve − yalnızca hemen arkasındaki sayıya (ya da paranteze) uygulanır: −3**2 = (−3)**2 = 9 ve √9! = (√9)! = 6. ! yalnızca hemen önündeki sayıya (ya da paranteze) uygulanır: 2*3! = 2*(3!) = 12. Sırayı değiştirmek için parantez kullan: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'Atlama';

  @override
  String get helpSkip =>
      'Plaka çok mu zor? Olası bir çözümü görmek ve başka bir plaka almak için Atla’ya dokun. Çözdüğün plakalar bir daha gelmez.';

  @override
  String get helpLevelsTitle => 'Seviyeler';

  @override
  String get helpKeyboardTitle => 'Klavye';

  @override
  String get helpKeyboard =>
      'Bilgisayarda operatörleri yaz: + - * (ya da x) / ( ) ! ^ (üs) | (mutlak değer), r (√), c (∛), [ ] (aşağı yuvarlama) ve süslü parantez (yukarı yuvarlama). Geri tuşu siler, ok tuşları imleci taşır ve Enter denklemi kontrol eder (doğru cevaptan sonra sonraki plakaya geçer).';

  @override
  String get opSqrt => 'karekök';

  @override
  String get opCbrt => 'küpkök';

  @override
  String get opFact => 'faktöriyel';

  @override
  String get opPow => 'üs';

  @override
  String get opAbs => 'mutlak değer';

  @override
  String get opFloor => 'aşağı yuvarlama';

  @override
  String get opCeil => 'yukarı yuvarlama';

  @override
  String get modeLabel => 'Oyun modu';

  @override
  String get modeRandom => 'Rastgele';

  @override
  String get modeSpecific => 'Seçmeli';

  @override
  String get modeAdventure => 'Macera';

  @override
  String get correctRepeated =>
      'Doğru! Bu plakayı daha önce çözmüştün, bu yüzden puan yok.';

  @override
  String get specificTitle => 'Bir plaka seç';

  @override
  String get specificPrompt => 'Çözmek istediğin plakanın 4 rakamını yaz.';

  @override
  String get specificField => 'Plaka rakamları';

  @override
  String get specificPlay => 'Oyna';

  @override
  String get specificInvalid => 'Tam olarak 4 rakam yaz.';

  @override
  String specificUnsolvable(String level) {
    return 'Bu plakanın $level seviyesinde çözümü yok. Başka bir seviye ya da plaka dene.';
  }

  @override
  String get specificAlreadySolved =>
      'Bu plakayı zaten çözdün: tekrar oynayabilirsin ama puan yok.';

  @override
  String get changePlate => 'Plakayı değiştir';

  @override
  String get moneyLabel => 'Jeton';

  @override
  String get adventureSolvedLabel => 'Plaka';

  @override
  String get adventurePotLabel => 'Ödül';

  @override
  String get adventureIntroTitle => 'Macera modu';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return '$money jeton ve yalnızca + − × ÷ ile parantezlerle başlarsın. Her doğru cevap jeton kazandırır; ne kadar hızlı olursan ödül o kadar büyük olur. Yanlış bir kontrol $penalty, atlamak $skip tutar. İşini kolaylaştırmak için ileri operatörler satın al. Jetonların biterse macera sona erer.';
  }

  @override
  String get adventureStart => 'Maceraya başla';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rekor: $count plaka',
      one: 'Rekor: $count plaka',
      zero: 'Rekor: plaka yok',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: kilitli, $price jeton';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '$symbol satın alınsın mı?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return '$price jeton tutar ve bu maceranın sonuna kadar açık kalır. $money jetonun var.';
  }

  @override
  String get adventureBuy => 'Satın al';

  @override
  String adventureCantAfford(int missing) {
    return 'Yeterli jeton yok: $missing eksik.';
  }

  @override
  String rewardMessage(int coins) {
    return 'Doğru! +$coins jeton';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins jeton';
  }

  @override
  String adventureSkip(int cost) {
    return 'Atla (−$cost)';
  }

  @override
  String get adventureGiveUp => 'Pes et';

  @override
  String get adventureGiveUpTitle => 'Maceradan vazgeçilsin mi?';

  @override
  String get adventureGiveUpBody =>
      'Macera şimdi biter; çözdüğün plakalar rekoruna sayılır.';

  @override
  String get adventureOverTitle => 'Macera bitti';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaka çözdün.',
      one: '$count plaka çözdün.',
      zero: 'Hiç plaka çözülmedi.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'Yeni rekor!';

  @override
  String get adventureRestart => 'Yeni macera';

  @override
  String get statAdventureBest => 'Macera rekoru';

  @override
  String get helpModesTitle => 'Modlar';

  @override
  String get helpModes =>
      'Rastgele: plakalar henüz çözmediklerin arasından çekilir. Seçmeli: çözmek istediğin plakayı yazarsın. Macera: jetonlar ve temel operatörlerle başla, çözerek jeton kazan, hata yapınca ya da atlayınca kaybet ve ileri operatörler satın al; jetonların biterse oyun biter.';

  @override
  String get difficultyLabel => 'Plaka zorluğu';

  @override
  String get difficultyShort => 'Plaka';

  @override
  String get difficultyAny => 'Herhangi';

  @override
  String get difficultyEasy => 'Kolay';

  @override
  String get difficultyIntermediate => 'Orta';

  @override
  String get difficultyHard => 'Zor';

  @override
  String get difficultyVeryHard => 'Çok zor';

  @override
  String get difficultyHardest => 'Aşırı zor';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: '+$bonus bonus',
      zero: 'bonus yok',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return '$level seviyesinde çözümü olan $difficulty zorlukta başka plaka kalmadı. Başka bir zorluk ya da seviye seç.';
  }

  @override
  String get helpDifficultyTitle => 'Plaka zorluğu';

  @override
  String get helpDifficulty =>
      'İzin verilen işlemleri belirleyen seviyenin yanı sıra, her plakanın çözüm bulmanın ne kadar zor olduğuna göre bir zorluğu vardır: kolay, orta, zor, çok zor ya da aşırı zor. Plakanın yanındaki rozet zorluğunu gösterir; rastgele modda çekilecek plakaların zorluğunu seçebilirsin. Daha zor plakalar ek puan getirir: orta +1, zor +2, çok zor +3 ve aşırı zor +5.';
}
