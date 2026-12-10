// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'Gunakan empat angka pada pelat nomor untuk menyusun sebuah persamaan.';

  @override
  String get groupMembersTitle => 'Anggota kelompok';

  @override
  String get languageLabel => 'Bahasa';

  @override
  String get navGame => 'Permainan';

  @override
  String get navProgress => 'Kemajuan';

  @override
  String get navHelp => 'Bantuan';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get levelLabel => 'Tingkat';

  @override
  String get levelEasy => 'Mudah';

  @override
  String get levelIntermediate => 'Menengah';

  @override
  String get levelAdvanced => 'Lanjutan';

  @override
  String get levelHard => 'Sulit';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points poin per pelat',
      one: '$points poin per pelat',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'BRASIL';

  @override
  String get leftSide => 'Sisi kiri';

  @override
  String get rightSide => 'Sisi kanan';

  @override
  String get formulaLabel => 'Rumus';

  @override
  String get operatorsLabel => 'Operator';

  @override
  String get editHint =>
      'Ketuk di antara kepingan untuk menaruh kursor, lalu ketuk operator untuk menyisipkannya di sana (atau seret operator ke baris).';

  @override
  String get verify => 'Periksa';

  @override
  String get skip => 'Lewati';

  @override
  String get nextPlate => 'Pelat berikutnya';

  @override
  String get clear => 'Kosongkan';

  @override
  String get deleteOperator => 'Hapus';

  @override
  String get moveLeft => 'Geser ke kiri';

  @override
  String get moveRight => 'Geser ke kanan';

  @override
  String get removeOperator => 'Kembalikan ke papan tombol';

  @override
  String get soundOn => 'Suara aktif';

  @override
  String get soundOff => 'Suara mati';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Benar! +$points poin',
      one: 'Benar! +$points poin',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'Kedua sisi berbeda: $left ≠ $right';
  }

  @override
  String get saveError =>
      'Tidak dapat menyimpan ke cloud. Periksa koneksi Anda.';

  @override
  String get errEmptySide =>
      'Setiap sisi tanda sama dengan memerlukan setidaknya satu angka.';

  @override
  String get errMissingOperator =>
      'Ada operator yang kurang di antara dua nilai (angka tidak boleh digabung).';

  @override
  String get errMissingOperand =>
      'Ada operator tanpa nilai untuk dioperasikan.';

  @override
  String errUnbalanced(String symbol) {
    return 'Simbol $symbol tidak memiliki pasangannya.';
  }

  @override
  String get errUnexpected => 'Ekspresinya belum lengkap.';

  @override
  String get errDivisionByZero => 'Pembagian dengan nol.';

  @override
  String get errNonIntegerDivision =>
      'Di tingkat ini, hasil pembagian harus bilangan bulat.';

  @override
  String get errNegativeRoot =>
      'Bilangan negatif tidak memiliki akar kuadrat real.';

  @override
  String get errInvalidFactorial =>
      'Faktorial hanya berlaku untuk bilangan bulat 0 sampai 17.';

  @override
  String get errInvalidPower => 'Pangkat ini tidak memiliki hasil real.';

  @override
  String get errOverflow => 'Hasilnya terlalu besar.';

  @override
  String errNotAllowed(String symbol) {
    return 'Operator $symbol tidak diizinkan di tingkat ini.';
  }

  @override
  String get skipDialogTitle => 'Pelat dilewati';

  @override
  String get skipSolutionIntro => 'Salah satu solusi yang mungkin:';

  @override
  String get continueLabel => 'Lanjutkan';

  @override
  String get close => 'Tutup';

  @override
  String get cancel => 'Batal';

  @override
  String get loadingPlate => 'Mengundi pelat…';

  @override
  String get loadingData => 'Memuat…';

  @override
  String get loadError => 'Tidak dapat memuat data Anda dari cloud.';

  @override
  String get retry => 'Coba lagi';

  @override
  String get allSolved =>
      'Anda telah menyelesaikan semua pelat di tingkat ini!';

  @override
  String get scoreLabel => 'Poin';

  @override
  String get solvedLabel => 'Selesai';

  @override
  String get skippedLabel => 'Dilewati';

  @override
  String get progressTitle => 'Kemajuan';

  @override
  String get solvedPlatesTitle => 'Pelat yang selesai';

  @override
  String get noSolvedYet => 'Belum ada pelat yang selesai. Ayo bermain!';

  @override
  String get rankingTitle => 'Peringkat';

  @override
  String get rankingEmpty => 'Belum ada skor.';

  @override
  String get rankingYou => 'Anda';

  @override
  String get anonymousPlayer => 'Pemain';

  @override
  String get refresh => 'Muat ulang';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get appearanceSection => 'Tampilan';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get fontSize => 'Ukuran huruf';

  @override
  String get fontFamily => 'Jenis huruf';

  @override
  String get fontPreview => 'Pratinjau: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'Warna tema';

  @override
  String get customColor => 'Warna kustom';

  @override
  String get presetThemes => 'Tema siap pakai';

  @override
  String get presetOcean => 'Samudra';

  @override
  String get presetForest => 'Hutan';

  @override
  String get presetSunset => 'Senja';

  @override
  String get presetLavender => 'Lavender';

  @override
  String get presetGraphite => 'Grafit';

  @override
  String get soundSection => 'Suara';

  @override
  String get soundEffects => 'Efek suara';

  @override
  String get soundEffectsSubtitle => 'Mati secara bawaan';

  @override
  String get languageSection => 'Bahasa';

  @override
  String get accountSection => 'Akun';

  @override
  String signedInAs(String email) {
    return 'Masuk sebagai $email';
  }

  @override
  String get signOut => 'Keluar';

  @override
  String get manageAccount => 'Kelola akun';

  @override
  String get chooseAvatar => 'Pilih avatar Anda';

  @override
  String avatarLabel(int number) {
    return 'Avatar $number';
  }

  @override
  String get avatarSaveFailed =>
      'Tidak dapat menyimpan ke cloud. Avatar hanya disimpan di perangkat ini.';

  @override
  String get resetSettings => 'Kembalikan bawaan';

  @override
  String get helpTitle => 'Cara bermain';

  @override
  String get helpGoalTitle => 'Tujuan';

  @override
  String get helpGoal =>
      'Setiap pelat memiliki 4 angka. Tanpa mengubah urutannya, sisipkan operator dan letakkan tanda = untuk menyusun persamaan yang benar. Contoh: dengan 8131, √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'Menyusun';

  @override
  String get helpHow =>
      'Ketuk kepingan di baris untuk menaruh kursor (garis berwarna) di sisi yang diketuk, lalu ketuk operator di papan tombol untuk menyisipkannya di sana; kursor maju, jadi Anda bisa menyisipkan beberapa berturut-turut. ⌫ Hapus membuang operator di kiri kursor dan Kosongkan membuang semuanya. Anda juga bisa menyeret: lepaskan operator di antara dua kepingan, seret tanda = untuk memindahkannya, atau seret operator keluar dari baris untuk membuangnya.';

  @override
  String get helpScaleTitle => 'Timbangan';

  @override
  String get helpScale =>
      'Timbangan menunjukkan nilai setiap sisi. Saat seimbang, persamaannya benar: ketuk Periksa untuk mendapat poin.';

  @override
  String get helpRulesTitle => 'Aturan';

  @override
  String get helpRules =>
      'Angka tidak boleh digabung (1 dan 2 tidak menjadi 12) dan semuanya harus dipakai. Hanya tingkat Mudah yang menerima pembagian dengan hasil bukan bilangan bulat.';

  @override
  String get helpOrderTitle => 'Urutan operasi';

  @override
  String get helpOrder =>
      '* dan / dikerjakan sebelum + dan −. √, ∛ dan − di depan angka hanya berlaku untuk angka (atau tanda kurung) tepat sesudahnya: −3**2 = (−3)**2 = 9 dan √9! = (√9)! = 6. ! hanya berlaku untuk angka (atau tanda kurung) tepat sebelumnya: 2*3! = 2*(3!) = 12. Gunakan tanda kurung untuk mengubah urutan: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'Melewati';

  @override
  String get helpSkip =>
      'Pelat terlalu sulit? Ketuk Lewati untuk melihat solusi yang mungkin dan mendapat pelat lain. Pelat yang sudah selesai tidak akan muncul lagi.';

  @override
  String get helpLevelsTitle => 'Tingkat';

  @override
  String get helpKeyboardTitle => 'Papan ketik';

  @override
  String get helpKeyboard =>
      'Di komputer, ketik operatornya: + - * (atau x) / ( ) ! ^ (pangkat) | (nilai mutlak), r (√), c (∛), [ ] (pembulatan ke bawah) dan kurung kurawal (pembulatan ke atas). Backspace menghapus, tombol panah menggeser kursor dan Enter memeriksa persamaan (dan lanjut ke pelat berikutnya setelah jawaban benar).';

  @override
  String get opSqrt => 'akar kuadrat';

  @override
  String get opCbrt => 'akar pangkat tiga';

  @override
  String get opFact => 'faktorial';

  @override
  String get opPow => 'pangkat';

  @override
  String get opAbs => 'nilai mutlak';

  @override
  String get opFloor => 'pembulatan ke bawah';

  @override
  String get opCeil => 'pembulatan ke atas';

  @override
  String get modeLabel => 'Mode permainan';

  @override
  String get modeRandom => 'Acak';

  @override
  String get modeSpecific => 'Pilihan';

  @override
  String get modeAdventure => 'Petualangan';

  @override
  String get correctRepeated =>
      'Benar! Anda sudah pernah menyelesaikan pelat ini, jadi tidak ada poin.';

  @override
  String get specificTitle => 'Pilih pelat';

  @override
  String get specificPrompt =>
      'Ketik 4 angka pelat yang ingin Anda selesaikan.';

  @override
  String get specificField => 'Angka pelat';

  @override
  String get specificPlay => 'Main';

  @override
  String get specificInvalid => 'Ketik tepat 4 angka.';

  @override
  String specificUnsolvable(String level) {
    return 'Pelat ini tidak memiliki solusi di tingkat $level. Coba tingkat atau pelat lain.';
  }

  @override
  String get specificAlreadySolved =>
      'Anda sudah menyelesaikan pelat ini: Anda bisa memainkannya lagi, tetapi tidak ada poin.';

  @override
  String get changePlate => 'Ganti pelat';

  @override
  String get moneyLabel => 'Koin';

  @override
  String get adventureSolvedLabel => 'Pelat';

  @override
  String get adventurePotLabel => 'Hadiah';

  @override
  String get adventureIntroTitle => 'Mode petualangan';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'Anda mulai dengan $money koin dan hanya + − × ÷ serta tanda kurung. Setiap jawaban benar memberi koin, dan makin cepat Anda, makin besar hadiahnya. Pemeriksaan yang salah berharga $penalty dan melewati berharga $skip. Beli operator lanjutan agar lebih mudah. Jika koin habis, petualangan selesai.';
  }

  @override
  String get adventureStart => 'Mulai petualangan';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rekor: $count pelat',
      one: 'Rekor: $count pelat',
      zero: 'Rekor: tidak ada pelat',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: terkunci, harga $price koin';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return 'Beli $symbol?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'Harganya $price koin dan tetap terbuka sampai akhir petualangan ini. Anda punya $money.';
  }

  @override
  String get adventureBuy => 'Beli';

  @override
  String adventureCantAfford(int missing) {
    return 'Koin tidak cukup: kurang $missing.';
  }

  @override
  String rewardMessage(int coins) {
    return 'Benar! +$coins koin';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins koin';
  }

  @override
  String adventureSkip(int cost) {
    return 'Lewati (−$cost)';
  }

  @override
  String get adventureGiveUp => 'Menyerah';

  @override
  String get adventureGiveUpTitle => 'Menyerah dari petualangan?';

  @override
  String get adventureGiveUpBody =>
      'Petualangan berakhir sekarang; pelat yang Anda selesaikan dihitung untuk rekor Anda.';

  @override
  String get adventureOverTitle => 'Petualangan selesai';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Anda menyelesaikan $count pelat.',
      one: 'Anda menyelesaikan $count pelat.',
      zero: 'Tidak ada pelat yang selesai.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'Rekor baru!';

  @override
  String get adventureRestart => 'Petualangan baru';

  @override
  String get statAdventureBest => 'Rekor petualangan';

  @override
  String get helpModesTitle => 'Mode';

  @override
  String get helpModes =>
      'Acak: pelat diundi dari yang belum Anda selesaikan. Pilihan: Anda mengetik pelat yang ingin diselesaikan. Petualangan: mulai dengan koin dan operator dasar, dapatkan koin dengan menyelesaikan, kehilangan koin karena salah atau melewati, dan beli operator lanjutan; jika koin habis, permainan berakhir.';

  @override
  String get difficultyLabel => 'Kesulitan pelat';

  @override
  String get difficultyShort => 'Pelat';

  @override
  String get difficultyAny => 'Apa saja';

  @override
  String get difficultyEasy => 'Mudah';

  @override
  String get difficultyIntermediate => 'Sedang';

  @override
  String get difficultyHard => 'Sulit';

  @override
  String get difficultyVeryHard => 'Sangat sulit';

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
    return 'Tidak ada lagi pelat dengan kesulitan $difficulty yang punya solusi di tingkat $level. Pilih kesulitan atau tingkat lain.';
  }

  @override
  String get helpDifficultyTitle => 'Kesulitan pelat';

  @override
  String get helpDifficulty =>
      'Selain tingkat, yang menentukan operasi yang boleh dipakai, setiap pelat punya kesulitan sesuai seberapa sulit mencari solusinya: mudah, sedang, sulit, sangat sulit, atau ekstrem. Lencana di samping pelat menunjukkan kesulitannya, dan di mode acak Anda bisa memilih kesulitan pelat yang diundi. Pelat yang lebih sulit bernilai poin tambahan: +1 sedang, +2 sulit, +3 sangat sulit, dan +5 ekstrem.';
}
