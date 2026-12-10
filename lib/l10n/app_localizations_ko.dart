// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline => '번호판의 네 숫자로 참인 등식을 만들어 보세요.';

  @override
  String get groupMembersTitle => '그룹 구성원';

  @override
  String get languageLabel => '언어';

  @override
  String get navGame => '게임';

  @override
  String get navProgress => '진행 상황';

  @override
  String get navHelp => '도움말';

  @override
  String get navSettings => '설정';

  @override
  String get levelLabel => '레벨';

  @override
  String get levelEasy => '쉬움';

  @override
  String get levelIntermediate => '보통';

  @override
  String get levelAdvanced => '고급';

  @override
  String get levelHard => '어려움';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '번호판당 $points점',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => '브라질';

  @override
  String get leftSide => '왼쪽';

  @override
  String get rightSide => '오른쪽';

  @override
  String get formulaLabel => '수식';

  @override
  String get operatorsLabel => '연산자';

  @override
  String get editHint =>
      '조각 사이를 탭해 커서를 놓고, 연산자를 탭하면 그 자리에 들어갑니다(연산자를 줄로 끌어다 놓아도 됩니다).';

  @override
  String get verify => '확인';

  @override
  String get skip => '건너뛰기';

  @override
  String get nextPlate => '다음 번호판';

  @override
  String get clear => '모두 지우기';

  @override
  String get deleteOperator => '지우기';

  @override
  String get moveLeft => '왼쪽으로 이동';

  @override
  String get moveRight => '오른쪽으로 이동';

  @override
  String get removeOperator => '키패드로 되돌리기';

  @override
  String get soundOn => '소리 켜짐';

  @override
  String get soundOff => '소리 꺼짐';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '정답! +$points점',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return '양쪽이 다릅니다: $left ≠ $right';
  }

  @override
  String get saveError => '클라우드에 저장하지 못했습니다. 연결을 확인하세요.';

  @override
  String get errEmptySide => '등호 양쪽에 숫자가 하나 이상 있어야 합니다.';

  @override
  String get errMissingOperator => '두 값 사이에 연산자가 없습니다(숫자는 이어 붙일 수 없습니다).';

  @override
  String get errMissingOperand => '계산할 대상이 없는 연산자가 있습니다.';

  @override
  String errUnbalanced(String symbol) {
    return '기호 $symbol의 짝이 없습니다.';
  }

  @override
  String get errUnexpected => '식이 완성되지 않았습니다.';

  @override
  String get errDivisionByZero => '0으로 나누었습니다.';

  @override
  String get errNonIntegerDivision => '이 레벨에서는 나눗셈 결과가 정수여야 합니다.';

  @override
  String get errNegativeRoot => '음수에는 실수 제곱근이 없습니다.';

  @override
  String get errInvalidFactorial => '팩토리얼은 0부터 17까지의 정수에만 쓸 수 있습니다.';

  @override
  String get errInvalidPower => '이 거듭제곱은 실수 결과가 없습니다.';

  @override
  String get errOverflow => '결과가 너무 큽니다.';

  @override
  String errNotAllowed(String symbol) {
    return '이 레벨에서는 연산자 $symbol을(를) 쓸 수 없습니다.';
  }

  @override
  String get skipDialogTitle => '번호판을 건너뛰었습니다';

  @override
  String get skipSolutionIntro => '가능한 풀이 하나:';

  @override
  String get continueLabel => '계속';

  @override
  String get close => '닫기';

  @override
  String get cancel => '취소';

  @override
  String get loadingPlate => '번호판을 뽑는 중…';

  @override
  String get loadingData => '불러오는 중…';

  @override
  String get loadError => '클라우드에서 데이터를 불러오지 못했습니다.';

  @override
  String get retry => '다시 시도';

  @override
  String get allSolved => '이 레벨의 번호판을 모두 풀었습니다!';

  @override
  String get scoreLabel => '점수';

  @override
  String get solvedLabel => '푼 문제';

  @override
  String get skippedLabel => '건너뜀';

  @override
  String get progressTitle => '진행 상황';

  @override
  String get solvedPlatesTitle => '푼 번호판';

  @override
  String get noSolvedYet => '아직 푼 번호판이 없습니다. 시작해 보세요!';

  @override
  String get rankingTitle => '순위';

  @override
  String get rankingEmpty => '아직 점수가 없습니다.';

  @override
  String get rankingYou => '나';

  @override
  String get anonymousPlayer => '플레이어';

  @override
  String get refresh => '새로고침';

  @override
  String get settingsTitle => '설정';

  @override
  String get appearanceSection => '화면';

  @override
  String get themeMode => '테마';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeLight => '밝게';

  @override
  String get themeDark => '어둡게';

  @override
  String get fontSize => '글자 크기';

  @override
  String get fontFamily => '글꼴';

  @override
  String get fontPreview => '미리 보기: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => '테마 색상';

  @override
  String get customColor => '사용자 지정 색상';

  @override
  String get presetThemes => '기본 제공 테마';

  @override
  String get presetOcean => '바다';

  @override
  String get presetForest => '숲';

  @override
  String get presetSunset => '노을';

  @override
  String get presetLavender => '라벤더';

  @override
  String get presetGraphite => '흑연';

  @override
  String get soundSection => '소리';

  @override
  String get soundEffects => '효과음';

  @override
  String get soundEffectsSubtitle => '기본값은 꺼짐';

  @override
  String get languageSection => '언어';

  @override
  String get accountSection => '계정';

  @override
  String signedInAs(String email) {
    return '$email(으)로 로그인됨';
  }

  @override
  String get signOut => '로그아웃';

  @override
  String get manageAccount => '계정 관리';

  @override
  String get chooseAvatar => '아바타 선택';

  @override
  String avatarLabel(int number) {
    return '아바타 $number';
  }

  @override
  String get avatarSaveFailed => '클라우드에 저장하지 못했습니다. 아바타는 이 기기에만 저장되었습니다.';

  @override
  String get resetSettings => '기본값으로 복원';

  @override
  String get helpTitle => '게임 방법';

  @override
  String get helpGoalTitle => '목표';

  @override
  String get helpGoal =>
      '번호판마다 숫자가 4개 있습니다. 순서를 바꾸지 않고 연산자를 넣고 = 기호를 놓아 참인 등식을 만드세요. 예: 8131이면 √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => '만드는 법';

  @override
  String get helpHow =>
      '줄의 조각을 탭하면 탭한 쪽에 커서(색깔 막대)가 놓입니다. 그다음 키패드의 연산자를 탭하면 그 자리에 들어가고, 커서가 앞으로 움직이므로 여러 개를 연달아 넣을 수 있습니다. ⌫ 지우기는 커서 왼쪽의 연산자를, 모두 지우기는 전부를 없앱니다. 끌어서 놓기도 됩니다: 연산자를 두 조각 사이에 놓거나, = 기호를 끌어 옮기거나, 연산자를 줄 밖으로 끌어내 없앨 수 있습니다.';

  @override
  String get helpScaleTitle => '저울';

  @override
  String get helpScale =>
      '저울은 양쪽의 값을 보여 줍니다. 균형이 맞으면 등식이 맞은 것이니 확인을 탭해 점수를 얻으세요.';

  @override
  String get helpRulesTitle => '규칙';

  @override
  String get helpRules =>
      '숫자는 이어 붙일 수 없고(1과 2로 12를 만들 수 없음) 모두 사용해야 합니다. 결과가 정수가 아닌 나눗셈은 쉬움 레벨에서만 허용됩니다.';

  @override
  String get helpOrderTitle => '연산 순서';

  @override
  String get helpOrder =>
      '* 와 / 는 + 와 − 보다 먼저 계산합니다. 숫자 앞의 √, ∛, − 는 바로 뒤의 숫자(또는 괄호)에만 적용됩니다: −3**2 = (−3)**2 = 9, √9! = (√9)! = 6. ! 는 바로 앞의 숫자(또는 괄호)에만 적용됩니다: 2*3! = 2*(3!) = 12. 순서를 바꾸려면 괄호를 쓰세요: −(3**2) = −9.';

  @override
  String get helpSkipTitle => '건너뛰기';

  @override
  String get helpSkip =>
      '번호판이 너무 어렵나요? 건너뛰기를 탭하면 가능한 풀이를 보고 다른 번호판을 받습니다. 이미 푼 번호판은 다시 나오지 않습니다.';

  @override
  String get helpLevelsTitle => '레벨';

  @override
  String get helpKeyboardTitle => '키보드';

  @override
  String get helpKeyboard =>
      '컴퓨터에서는 연산자를 입력할 수 있습니다: + - * (또는 x) / ( ) ! ^ (거듭제곱) | (절댓값), r (√), c (∛), [ ] (내림), 중괄호 (올림). Backspace는 지우기, 화살표 키는 커서 이동, Enter는 등식 확인입니다(정답 후에는 다음 번호판으로).';

  @override
  String get opSqrt => '제곱근';

  @override
  String get opCbrt => '세제곱근';

  @override
  String get opFact => '팩토리얼';

  @override
  String get opPow => '거듭제곱';

  @override
  String get opAbs => '절댓값';

  @override
  String get opFloor => '내림';

  @override
  String get opCeil => '올림';

  @override
  String get modeLabel => '게임 모드';

  @override
  String get modeRandom => '무작위';

  @override
  String get modeSpecific => '지정';

  @override
  String get modeAdventure => '모험';

  @override
  String get correctRepeated => '정답! 이미 푼 번호판이라 점수는 없습니다.';

  @override
  String get specificTitle => '번호판 선택';

  @override
  String get specificPrompt => '풀고 싶은 번호판의 숫자 4개를 입력하세요.';

  @override
  String get specificField => '번호판 숫자';

  @override
  String get specificPlay => '시작';

  @override
  String get specificInvalid => '숫자를 정확히 4개 입력하세요.';

  @override
  String specificUnsolvable(String level) {
    return '이 번호판은 $level 레벨에서 풀 수 없습니다. 다른 레벨이나 다른 번호판을 시도해 보세요.';
  }

  @override
  String get specificAlreadySolved => '이미 푼 번호판입니다. 다시 할 수는 있지만 점수는 없습니다.';

  @override
  String get changePlate => '번호판 바꾸기';

  @override
  String get moneyLabel => '코인';

  @override
  String get adventureSolvedLabel => '번호판';

  @override
  String get adventurePotLabel => '상금';

  @override
  String get adventureIntroTitle => '모험 모드';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return '$money 코인과 + − × ÷, 괄호만 가지고 시작합니다. 맞힐 때마다 코인을 얻고, 빠를수록 상금이 큽니다. 틀린 확인은 $penalty, 건너뛰기는 $skip이 듭니다. 고급 연산자를 사면 더 쉬워집니다. 코인이 떨어지면 모험이 끝납니다.';
  }

  @override
  String get adventureStart => '모험 시작';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '최고 기록: $count개',
      zero: '최고 기록: 0개',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: 잠김, $price 코인';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '$symbol을(를) 살까요?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return '$price 코인이며 이번 모험이 끝날 때까지 열려 있습니다. 가진 코인: $money.';
  }

  @override
  String get adventureBuy => '구매';

  @override
  String adventureCantAfford(int missing) {
    return '코인이 부족합니다: $missing 더 필요합니다.';
  }

  @override
  String rewardMessage(int coins) {
    return '정답! +$coins 코인';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins 코인';
  }

  @override
  String adventureSkip(int cost) {
    return '건너뛰기 (−$cost)';
  }

  @override
  String get adventureGiveUp => '포기';

  @override
  String get adventureGiveUpTitle => '모험을 포기할까요?';

  @override
  String get adventureGiveUpBody => '모험이 지금 끝납니다. 푼 번호판은 최고 기록에 반영됩니다.';

  @override
  String get adventureOverTitle => '모험 종료';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '번호판 $count개를 풀었습니다.',
      zero: '푼 번호판이 없습니다.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => '신기록!';

  @override
  String get adventureRestart => '새 모험';

  @override
  String get statAdventureBest => '모험 최고 기록';

  @override
  String get helpModesTitle => '모드';

  @override
  String get helpModes =>
      '무작위: 아직 풀지 않은 번호판 중에서 뽑습니다. 지정: 풀고 싶은 번호판을 입력합니다. 모험: 코인과 기본 연산자로 시작해 풀면 코인을 얻고, 틀리거나 건너뛰면 잃으며, 고급 연산자를 살 수 있습니다. 코인이 떨어지면 게임이 끝납니다.';

  @override
  String get difficultyLabel => '번호판 난이도';

  @override
  String get difficultyShort => '번호판';

  @override
  String get difficultyAny => '전체';

  @override
  String get difficultyEasy => '쉬움';

  @override
  String get difficultyIntermediate => '보통';

  @override
  String get difficultyHard => '어려움';

  @override
  String get difficultyVeryHard => '매우 어려움';

  @override
  String get difficultyHardest => '극한';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: '보너스 +$bonus',
      zero: '보너스 없음',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return '$level 레벨에서 풀 수 있는 난이도 $difficulty의 번호판이 더 이상 없습니다. 다른 난이도나 레벨을 선택하세요.';
  }

  @override
  String get helpDifficultyTitle => '번호판 난이도';

  @override
  String get helpDifficulty =>
      '사용할 수 있는 연산자를 정하는 레벨과 별도로, 각 번호판에는 답을 찾기가 얼마나 어려운지에 따른 난이도가 있습니다: 쉬움, 보통, 어려움, 매우 어려움, 극한. 번호판 옆의 배지가 난이도를 보여 주며, 무작위 모드에서는 나올 번호판의 난이도를 고를 수 있습니다. 어려운 번호판일수록 보너스 점수를 받습니다: 보통 +1, 어려움 +2, 매우 어려움 +3, 극한 +5.';
}
