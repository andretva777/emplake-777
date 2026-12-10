// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'Dùng bốn chữ số trên biển số để lập một đẳng thức đúng.';

  @override
  String get groupMembersTitle => 'Thành viên nhóm';

  @override
  String get languageLabel => 'Ngôn ngữ';

  @override
  String get navGame => 'Trò chơi';

  @override
  String get navProgress => 'Tiến độ';

  @override
  String get navHelp => 'Trợ giúp';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get levelLabel => 'Cấp độ';

  @override
  String get levelEasy => 'Dễ';

  @override
  String get levelIntermediate => 'Trung bình';

  @override
  String get levelAdvanced => 'Nâng cao';

  @override
  String get levelHard => 'Khó';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points điểm mỗi biển số',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'BRAZIL';

  @override
  String get leftSide => 'Vế trái';

  @override
  String get rightSide => 'Vế phải';

  @override
  String get formulaLabel => 'Công thức';

  @override
  String get operatorsLabel => 'Phép toán';

  @override
  String get editHint =>
      'Chạm vào giữa các mảnh để đặt con trỏ, rồi chạm một phép toán để chèn vào đó (hoặc kéo phép toán vào hàng).';

  @override
  String get verify => 'Kiểm tra';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get nextPlate => 'Biển số tiếp theo';

  @override
  String get clear => 'Xóa hết';

  @override
  String get deleteOperator => 'Xóa';

  @override
  String get moveLeft => 'Sang trái';

  @override
  String get moveRight => 'Sang phải';

  @override
  String get removeOperator => 'Trả về bàn phím';

  @override
  String get soundOn => 'Bật âm thanh';

  @override
  String get soundOff => 'Tắt âm thanh';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Đúng rồi! +$points điểm',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'Hai vế khác nhau: $left ≠ $right';
  }

  @override
  String get saveError => 'Không thể lưu lên đám mây. Hãy kiểm tra kết nối.';

  @override
  String get errEmptySide => 'Mỗi vế của dấu bằng cần ít nhất một chữ số.';

  @override
  String get errMissingOperator =>
      'Thiếu phép toán giữa hai giá trị (không được ghép các chữ số).';

  @override
  String get errMissingOperand => 'Có một phép toán không có gì để tính.';

  @override
  String errUnbalanced(String symbol) {
    return 'Ký hiệu $symbol thiếu cặp của nó.';
  }

  @override
  String get errUnexpected => 'Biểu thức chưa hoàn chỉnh.';

  @override
  String get errDivisionByZero => 'Chia cho số không.';

  @override
  String get errNonIntegerDivision =>
      'Ở cấp độ này, phép chia phải cho kết quả nguyên.';

  @override
  String get errNegativeRoot => 'Số âm không có căn bậc hai thực.';

  @override
  String get errInvalidFactorial =>
      'Giai thừa chỉ dùng cho số nguyên từ 0 đến 17.';

  @override
  String get errInvalidPower => 'Lũy thừa này không có kết quả thực.';

  @override
  String get errOverflow => 'Kết quả quá lớn.';

  @override
  String errNotAllowed(String symbol) {
    return 'Phép toán $symbol không được phép ở cấp độ này.';
  }

  @override
  String get skipDialogTitle => 'Đã bỏ qua biển số';

  @override
  String get skipSolutionIntro => 'Một lời giải có thể là:';

  @override
  String get continueLabel => 'Tiếp tục';

  @override
  String get close => 'Đóng';

  @override
  String get cancel => 'Hủy';

  @override
  String get loadingPlate => 'Đang chọn biển số…';

  @override
  String get loadingData => 'Đang tải…';

  @override
  String get loadError => 'Không thể tải dữ liệu của bạn từ đám mây.';

  @override
  String get retry => 'Thử lại';

  @override
  String get allSolved => 'Bạn đã giải hết các biển số ở cấp độ này!';

  @override
  String get scoreLabel => 'Điểm';

  @override
  String get solvedLabel => 'Đã giải';

  @override
  String get skippedLabel => 'Đã bỏ qua';

  @override
  String get progressTitle => 'Tiến độ';

  @override
  String get solvedPlatesTitle => 'Biển số đã giải';

  @override
  String get noSolvedYet => 'Chưa giải biển số nào. Chơi thôi!';

  @override
  String get rankingTitle => 'Bảng xếp hạng';

  @override
  String get rankingEmpty => 'Chưa có điểm nào.';

  @override
  String get rankingYou => 'bạn';

  @override
  String get anonymousPlayer => 'Người chơi';

  @override
  String get refresh => 'Làm mới';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get appearanceSection => 'Giao diện';

  @override
  String get themeMode => 'Chủ đề';

  @override
  String get themeSystem => 'Hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get fontSize => 'Cỡ chữ';

  @override
  String get fontFamily => 'Phông chữ';

  @override
  String get fontPreview => 'Xem trước: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'Màu chủ đề';

  @override
  String get customColor => 'Màu tùy chỉnh';

  @override
  String get presetThemes => 'Chủ đề có sẵn';

  @override
  String get presetOcean => 'Đại dương';

  @override
  String get presetForest => 'Rừng';

  @override
  String get presetSunset => 'Hoàng hôn';

  @override
  String get presetLavender => 'Oải hương';

  @override
  String get presetGraphite => 'Than chì';

  @override
  String get soundSection => 'Âm thanh';

  @override
  String get soundEffects => 'Hiệu ứng âm thanh';

  @override
  String get soundEffectsSubtitle => 'Tắt theo mặc định';

  @override
  String get languageSection => 'Ngôn ngữ';

  @override
  String get accountSection => 'Tài khoản';

  @override
  String signedInAs(String email) {
    return 'Đã đăng nhập: $email';
  }

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get manageAccount => 'Quản lý tài khoản';

  @override
  String get chooseAvatar => 'Chọn ảnh đại diện';

  @override
  String avatarLabel(int number) {
    return 'Ảnh đại diện $number';
  }

  @override
  String get avatarSaveFailed =>
      'Không thể lưu lên đám mây. Ảnh đại diện chỉ được lưu trên thiết bị này.';

  @override
  String get resetSettings => 'Khôi phục mặc định';

  @override
  String get helpTitle => 'Cách chơi';

  @override
  String get helpGoalTitle => 'Mục tiêu';

  @override
  String get helpGoal =>
      'Mỗi biển số có 4 chữ số. Không đổi thứ tự của chúng, hãy chèn phép toán và đặt dấu = để lập một đẳng thức đúng. Ví dụ: với 8131, √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'Cách lập';

  @override
  String get helpHow =>
      'Chạm một mảnh trên hàng để đặt con trỏ (vạch màu) ở phía vừa chạm, rồi chạm một phép toán trên bàn phím để chèn vào đó; con trỏ tiến lên nên bạn có thể chèn liên tiếp nhiều phép toán. ⌫ Xóa bỏ phép toán bên trái con trỏ và Xóa hết bỏ tất cả. Bạn cũng có thể kéo: thả phép toán vào giữa hai mảnh, kéo dấu = để di chuyển nó, hoặc kéo phép toán ra khỏi hàng để bỏ nó.';

  @override
  String get helpScaleTitle => 'Cái cân';

  @override
  String get helpScale =>
      'Cái cân cho thấy giá trị của mỗi vế. Khi cân bằng là đẳng thức đúng: chạm Kiểm tra để ghi điểm.';

  @override
  String get helpRulesTitle => 'Luật chơi';

  @override
  String get helpRules =>
      'Không được ghép các chữ số (1 và 2 không thành 12) và phải dùng tất cả. Chỉ cấp độ Dễ chấp nhận phép chia có kết quả không nguyên.';

  @override
  String get helpOrderTitle => 'Thứ tự phép tính';

  @override
  String get helpOrder =>
      '* và / được tính trước + và −. √, ∛ và dấu − đứng trước một số chỉ áp dụng cho số (hoặc ngoặc) ngay sau nó: −3**2 = (−3)**2 = 9 và √9! = (√9)! = 6. ! chỉ áp dụng cho số (hoặc ngoặc) ngay trước nó: 2*3! = 2*(3!) = 12. Dùng ngoặc để đổi thứ tự: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'Bỏ qua';

  @override
  String get helpSkip =>
      'Biển số quá khó? Chạm Bỏ qua để xem một lời giải có thể và nhận biển số khác. Biển số đã giải sẽ không quay lại.';

  @override
  String get helpLevelsTitle => 'Cấp độ';

  @override
  String get helpKeyboardTitle => 'Bàn phím';

  @override
  String get helpKeyboard =>
      'Trên máy tính, gõ các phép toán: + - * (hoặc x) / ( ) ! ^ (lũy thừa) | (giá trị tuyệt đối), r (√), c (∛), [ ] (làm tròn xuống) và ngoặc nhọn (làm tròn lên). Backspace để xóa, phím mũi tên di chuyển con trỏ và Enter kiểm tra phương trình (và chuyển sang biển số tiếp theo sau khi trả lời đúng).';

  @override
  String get opSqrt => 'căn bậc hai';

  @override
  String get opCbrt => 'căn bậc ba';

  @override
  String get opFact => 'giai thừa';

  @override
  String get opPow => 'lũy thừa';

  @override
  String get opAbs => 'giá trị tuyệt đối';

  @override
  String get opFloor => 'làm tròn xuống';

  @override
  String get opCeil => 'làm tròn lên';

  @override
  String get modeLabel => 'Chế độ chơi';

  @override
  String get modeRandom => 'Ngẫu nhiên';

  @override
  String get modeSpecific => 'Tự chọn';

  @override
  String get modeAdventure => 'Phiêu lưu';

  @override
  String get correctRepeated =>
      'Đúng rồi! Bạn đã giải biển số này trước đó nên không được điểm.';

  @override
  String get specificTitle => 'Chọn biển số';

  @override
  String get specificPrompt => 'Gõ 4 chữ số của biển số bạn muốn giải.';

  @override
  String get specificField => 'Chữ số biển số';

  @override
  String get specificPlay => 'Chơi';

  @override
  String get specificInvalid => 'Hãy gõ đúng 4 chữ số.';

  @override
  String specificUnsolvable(String level) {
    return 'Biển số này không có lời giải ở cấp độ $level. Hãy thử cấp độ khác hoặc biển số khác.';
  }

  @override
  String get specificAlreadySolved =>
      'Bạn đã giải biển số này: có thể chơi lại nhưng không được điểm.';

  @override
  String get changePlate => 'Đổi biển số';

  @override
  String get moneyLabel => 'Xu';

  @override
  String get adventureSolvedLabel => 'Biển số';

  @override
  String get adventurePotLabel => 'Giải thưởng';

  @override
  String get adventureIntroTitle => 'Chế độ phiêu lưu';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'Bạn bắt đầu với $money xu và chỉ có + − × ÷ cùng dấu ngoặc. Mỗi câu đúng được thưởng xu, càng nhanh thưởng càng lớn. Kiểm tra sai mất $penalty và bỏ qua mất $skip. Hãy mua phép toán nâng cao cho dễ hơn. Hết xu là kết thúc cuộc phiêu lưu.';
  }

  @override
  String get adventureStart => 'Bắt đầu phiêu lưu';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kỷ lục: $count biển số',
      zero: 'Kỷ lục: chưa có biển số',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: đang khóa, giá $price xu';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return 'Mua $symbol?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'Giá $price xu và được mở đến hết cuộc phiêu lưu này. Bạn có $money.';
  }

  @override
  String get adventureBuy => 'Mua';

  @override
  String adventureCantAfford(int missing) {
    return 'Không đủ xu: còn thiếu $missing.';
  }

  @override
  String rewardMessage(int coins) {
    return 'Đúng rồi! +$coins xu';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins xu';
  }

  @override
  String adventureSkip(int cost) {
    return 'Bỏ qua (−$cost)';
  }

  @override
  String get adventureGiveUp => 'Bỏ cuộc';

  @override
  String get adventureGiveUpTitle => 'Bỏ cuộc phiêu lưu?';

  @override
  String get adventureGiveUpBody =>
      'Cuộc phiêu lưu kết thúc ngay; các biển số đã giải được tính vào kỷ lục của bạn.';

  @override
  String get adventureOverTitle => 'Phiêu lưu kết thúc';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bạn đã giải $count biển số.',
      zero: 'Chưa giải được biển số nào.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'Kỷ lục mới!';

  @override
  String get adventureRestart => 'Phiêu lưu mới';

  @override
  String get statAdventureBest => 'Kỷ lục phiêu lưu';

  @override
  String get helpModesTitle => 'Chế độ';

  @override
  String get helpModes =>
      'Ngẫu nhiên: biển số được chọn từ những biển bạn chưa giải. Tự chọn: bạn gõ biển số muốn giải. Phiêu lưu: bắt đầu với xu và các phép toán cơ bản, giải đúng để kiếm xu, sai hoặc bỏ qua thì mất xu, và mua phép toán nâng cao; hết xu là thua.';

  @override
  String get difficultyLabel => 'Độ khó biển số';

  @override
  String get difficultyShort => 'Biển số';

  @override
  String get difficultyAny => 'Bất kỳ';

  @override
  String get difficultyEasy => 'Dễ';

  @override
  String get difficultyIntermediate => 'Trung bình';

  @override
  String get difficultyHard => 'Khó';

  @override
  String get difficultyVeryHard => 'Rất khó';

  @override
  String get difficultyHardest => 'Cực khó';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'thưởng +$bonus',
      zero: 'không thưởng',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'Không còn biển số độ khó $difficulty nào có lời giải ở cấp độ $level. Hãy chọn độ khó hoặc cấp độ khác.';
  }

  @override
  String get helpDifficultyTitle => 'Độ khó biển số';

  @override
  String get helpDifficulty =>
      'Ngoài cấp độ (quy định các phép toán được dùng), mỗi biển số có một độ khó tùy theo mức khó tìm lời giải: dễ, trung bình, khó, rất khó hoặc cực khó. Huy hiệu cạnh biển số cho biết độ khó của nó, và ở chế độ ngẫu nhiên bạn có thể chọn độ khó của biển số được rút. Biển số khó hơn được thêm điểm: +1 trung bình, +2 khó, +3 rất khó và +5 cực khó.';
}
