// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline => '用车牌上的四个数字组成一个成立的等式。';

  @override
  String get groupMembersTitle => '小组成员';

  @override
  String get languageLabel => '语言';

  @override
  String get navGame => '游戏';

  @override
  String get navProgress => '进度';

  @override
  String get navHelp => '帮助';

  @override
  String get navSettings => '设置';

  @override
  String get levelLabel => '等级';

  @override
  String get levelEasy => '简单';

  @override
  String get levelIntermediate => '中等';

  @override
  String get levelAdvanced => '进阶';

  @override
  String get levelHard => '困难';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '每块车牌 $points 分',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => '巴西';

  @override
  String get leftSide => '左边';

  @override
  String get rightSide => '右边';

  @override
  String get formulaLabel => '公式';

  @override
  String get operatorsLabel => '运算符';

  @override
  String get editHint => '点击两个方块之间放置光标，再点击运算符将其插入该处（也可以把运算符拖到这一行）。';

  @override
  String get verify => '检查';

  @override
  String get skip => '跳过';

  @override
  String get nextPlate => '下一块车牌';

  @override
  String get clear => '清空';

  @override
  String get deleteOperator => '删除';

  @override
  String get moveLeft => '左移';

  @override
  String get moveRight => '右移';

  @override
  String get removeOperator => '放回键盘';

  @override
  String get soundOn => '声音已开启';

  @override
  String get soundOff => '声音已关闭';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '答对了！+$points 分',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return '两边不相等：$left ≠ $right';
  }

  @override
  String get saveError => '无法保存到云端，请检查网络连接。';

  @override
  String get errEmptySide => '等号两边都至少需要一个数字。';

  @override
  String get errMissingOperator => '两个值之间缺少运算符（数字不能拼接）。';

  @override
  String get errMissingOperand => '有一个运算符没有可运算的对象。';

  @override
  String errUnbalanced(String symbol) {
    return '符号 $symbol 缺少配对。';
  }

  @override
  String get errUnexpected => '表达式不完整。';

  @override
  String get errDivisionByZero => '除数为零。';

  @override
  String get errNonIntegerDivision => '在此难度下，除法结果必须是整数。';

  @override
  String get errNegativeRoot => '负数没有实数平方根。';

  @override
  String get errInvalidFactorial => '阶乘只适用于 0 到 17 的整数。';

  @override
  String get errInvalidPower => '这个乘方没有实数结果。';

  @override
  String get errOverflow => '结果太大了。';

  @override
  String errNotAllowed(String symbol) {
    return '此难度不允许使用运算符 $symbol。';
  }

  @override
  String get skipDialogTitle => '已跳过车牌';

  @override
  String get skipSolutionIntro => '一种可能的解法是：';

  @override
  String get continueLabel => '继续';

  @override
  String get close => '关闭';

  @override
  String get cancel => '取消';

  @override
  String get loadingPlate => '正在抽取车牌…';

  @override
  String get loadingData => '正在加载…';

  @override
  String get loadError => '无法从云端加载你的数据。';

  @override
  String get retry => '重试';

  @override
  String get allSolved => '你已解出此难度的所有车牌！';

  @override
  String get scoreLabel => '分数';

  @override
  String get solvedLabel => '已解';

  @override
  String get skippedLabel => '已跳过';

  @override
  String get progressTitle => '进度';

  @override
  String get solvedPlatesTitle => '已解出的车牌';

  @override
  String get noSolvedYet => '还没有解出车牌，快去玩吧！';

  @override
  String get rankingTitle => '排行榜';

  @override
  String get rankingEmpty => '暂无分数。';

  @override
  String get rankingYou => '你';

  @override
  String get anonymousPlayer => '玩家';

  @override
  String get refresh => '刷新';

  @override
  String get settingsTitle => '设置';

  @override
  String get appearanceSection => '外观';

  @override
  String get themeMode => '主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get fontSize => '字体大小';

  @override
  String get fontFamily => '字体';

  @override
  String get fontPreview => '预览：(5 − 2)! = 6 × 1';

  @override
  String get seedColor => '主题颜色';

  @override
  String get customColor => '自定义颜色';

  @override
  String get presetThemes => '现成主题';

  @override
  String get presetOcean => '海洋';

  @override
  String get presetForest => '森林';

  @override
  String get presetSunset => '日落';

  @override
  String get presetLavender => '薰衣草';

  @override
  String get presetGraphite => '石墨';

  @override
  String get soundSection => '声音';

  @override
  String get soundEffects => '音效';

  @override
  String get soundEffectsSubtitle => '默认关闭';

  @override
  String get languageSection => '语言';

  @override
  String get accountSection => '账号';

  @override
  String signedInAs(String email) {
    return '已登录：$email';
  }

  @override
  String get signOut => '退出登录';

  @override
  String get manageAccount => '管理账号';

  @override
  String get chooseAvatar => '选择你的头像';

  @override
  String avatarLabel(int number) {
    return '头像 $number';
  }

  @override
  String get avatarSaveFailed => '无法保存到云端。头像只保存在这台设备上。';

  @override
  String get resetSettings => '恢复默认';

  @override
  String get helpTitle => '玩法说明';

  @override
  String get helpGoalTitle => '目标';

  @override
  String get helpGoal =>
      '每块车牌有 4 个数字。不改变它们的顺序，插入运算符并放置 = 号，组成一个成立的等式。例如：8131 可以写成 √(8 + 1) = 3 ** 1。';

  @override
  String get helpHowTitle => '如何组成';

  @override
  String get helpHow =>
      '点击这一行中的方块，光标（彩色竖线）会移到你点击的那一侧；再点击键盘上的运算符即可插入到该处。光标会自动后移，所以可以连续插入多个。⌫ 删除会去掉光标左边的运算符，清空会去掉全部。也可以拖动：把运算符放到两个方块之间，拖动 = 号来移动它，或把运算符拖出这一行来移除它。';

  @override
  String get helpScaleTitle => '天平';

  @override
  String get helpScale => '天平显示两边的值。天平平衡时等式成立：点击检查即可得分。';

  @override
  String get helpRulesTitle => '规则';

  @override
  String get helpRules => '数字不能拼接（1 和 2 不能变成 12），而且必须全部用上。只有简单难度允许结果不是整数的除法。';

  @override
  String get helpOrderTitle => '运算顺序';

  @override
  String get helpOrder =>
      '* 和 / 先于 + 和 − 计算。数字前面的 √、∛ 和 − 只作用于紧跟其后的数字（或括号）：−3**2 = (−3)**2 = 9，√9! = (√9)! = 6。! 只作用于紧挨其前的数字（或括号）：2*3! = 2*(3!) = 12。用括号可以改变顺序：−(3**2) = −9。';

  @override
  String get helpSkipTitle => '跳过';

  @override
  String get helpSkip => '车牌太难？点击跳过可以看到一种可能的解法，并换一块车牌。已经解出的车牌不会再出现。';

  @override
  String get helpLevelsTitle => '等级';

  @override
  String get helpKeyboardTitle => '键盘';

  @override
  String get helpKeyboard =>
      '在电脑上可以直接输入运算符：+ - *（或 x）/ ( ) ! ^（乘方）|（绝对值）、r（√）、c（∛）、[ ]（向下取整）和花括号（向上取整）。退格键删除，方向键移动光标，回车键检查等式（答对后进入下一块车牌）。';

  @override
  String get opSqrt => '平方根';

  @override
  String get opCbrt => '立方根';

  @override
  String get opFact => '阶乘';

  @override
  String get opPow => '乘方';

  @override
  String get opAbs => '绝对值';

  @override
  String get opFloor => '向下取整';

  @override
  String get opCeil => '向上取整';

  @override
  String get modeLabel => '游戏模式';

  @override
  String get modeRandom => '随机';

  @override
  String get modeSpecific => '指定';

  @override
  String get modeAdventure => '冒险';

  @override
  String get correctRepeated => '答对了！你之前已经解出过这块车牌，所以不加分。';

  @override
  String get specificTitle => '选择车牌';

  @override
  String get specificPrompt => '输入你想解的车牌的 4 个数字。';

  @override
  String get specificField => '车牌数字';

  @override
  String get specificPlay => '开始';

  @override
  String get specificInvalid => '请正好输入 4 个数字。';

  @override
  String specificUnsolvable(String level) {
    return '这块车牌在“$level”难度下无解。请换一个难度或另一块车牌。';
  }

  @override
  String get specificAlreadySolved => '你已经解出过这块车牌：可以再玩一次，但不加分。';

  @override
  String get changePlate => '更换车牌';

  @override
  String get moneyLabel => '金币';

  @override
  String get adventureSolvedLabel => '车牌';

  @override
  String get adventurePotLabel => '奖励';

  @override
  String get adventureIntroTitle => '冒险模式';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return '开始时你有 $money 金币，只能使用 + − × ÷ 和括号。每答对一次都能获得金币，越快奖励越多。检查错误扣 $penalty，跳过扣 $skip。购买进阶运算符会让游戏更容易。金币用完，冒险就结束了。';
  }

  @override
  String get adventureStart => '开始冒险';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最佳：$count 块车牌',
      zero: '最佳：0 块车牌',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name：未解锁，需要 $price 金币';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '购买 $symbol？';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return '需要 $price 金币，在本次冒险结束前一直可用。你有 $money。';
  }

  @override
  String get adventureBuy => '购买';

  @override
  String adventureCantAfford(int missing) {
    return '金币不足：还差 $missing。';
  }

  @override
  String rewardMessage(int coins) {
    return '答对了！+$coins 金币';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins 金币';
  }

  @override
  String adventureSkip(int cost) {
    return '跳过（−$cost）';
  }

  @override
  String get adventureGiveUp => '放弃';

  @override
  String get adventureGiveUpTitle => '放弃这次冒险？';

  @override
  String get adventureGiveUpBody => '冒险将立即结束；已解出的车牌会计入你的最佳成绩。';

  @override
  String get adventureOverTitle => '冒险结束';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你解出了 $count 块车牌。',
      zero: '没有解出车牌。',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => '新纪录！';

  @override
  String get adventureRestart => '新的冒险';

  @override
  String get statAdventureBest => '冒险最佳';

  @override
  String get helpModesTitle => '模式';

  @override
  String get helpModes =>
      '随机：从你还没解出的车牌中抽取。指定：输入你想解的车牌。冒险：带着金币和基础运算符开始，答对赚金币，答错或跳过会损失金币，还可以购买进阶运算符；金币用完游戏就结束。';

  @override
  String get difficultyLabel => '车牌难度';

  @override
  String get difficultyShort => '车牌';

  @override
  String get difficultyAny => '任意';

  @override
  String get difficultyEasy => '简单';

  @override
  String get difficultyIntermediate => '中等';

  @override
  String get difficultyHard => '困难';

  @override
  String get difficultyVeryHard => '非常困难';

  @override
  String get difficultyHardest => '极难';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: '奖励 +$bonus',
      zero: '无奖励',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return '在$level等级下，已没有难度为$difficulty且有解的车牌。请选择其他难度或等级。';
  }

  @override
  String get helpDifficultyTitle => '车牌难度';

  @override
  String get helpDifficulty =>
      '除了决定可用运算符的等级之外，每块车牌还有一个难度，取决于找到答案有多难：简单、中等、困难、非常困难或极难。车牌旁的徽章显示它的难度；在随机模式中，你可以选择抽到的车牌难度。越难的车牌加分越多：中等 +1，困难 +2，非常困难 +3，极难 +5。';
}
