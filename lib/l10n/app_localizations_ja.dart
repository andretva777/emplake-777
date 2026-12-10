// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline => 'ナンバープレートの4つの数字で正しい等式を作ろう。';

  @override
  String get groupMembersTitle => 'グループのメンバー';

  @override
  String get languageLabel => '言語';

  @override
  String get navGame => 'ゲーム';

  @override
  String get navProgress => '進捗';

  @override
  String get navHelp => 'ヘルプ';

  @override
  String get navSettings => '設定';

  @override
  String get levelLabel => 'レベル';

  @override
  String get levelEasy => 'やさしい';

  @override
  String get levelIntermediate => 'ふつう';

  @override
  String get levelAdvanced => '上級';

  @override
  String get levelHard => 'むずかしい';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '1プレートにつき$points点',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'ブラジル';

  @override
  String get leftSide => '左辺';

  @override
  String get rightSide => '右辺';

  @override
  String get formulaLabel => '数式';

  @override
  String get operatorsLabel => '演算子';

  @override
  String get editHint =>
      'ピースの間をタップしてカーソルを置き、演算子をタップするとそこに挿入されます（演算子を行にドラッグしてもOK）。';

  @override
  String get verify => 'チェック';

  @override
  String get skip => 'スキップ';

  @override
  String get nextPlate => '次のプレート';

  @override
  String get clear => 'クリア';

  @override
  String get deleteOperator => '削除';

  @override
  String get moveLeft => '左へ移動';

  @override
  String get moveRight => '右へ移動';

  @override
  String get removeOperator => 'キーパッドに戻す';

  @override
  String get soundOn => 'サウンド オン';

  @override
  String get soundOff => 'サウンド オフ';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '正解！ +$points点',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return '両辺が違います：$left ≠ $right';
  }

  @override
  String get saveError => 'クラウドに保存できませんでした。接続を確認してください。';

  @override
  String get errEmptySide => '等号の両側に少なくとも1つの数字が必要です。';

  @override
  String get errMissingOperator => '2つの値の間に演算子がありません（数字はつなげられません）。';

  @override
  String get errMissingOperand => '計算する対象のない演算子があります。';

  @override
  String errUnbalanced(String symbol) {
    return '記号 $symbol の対になる記号がありません。';
  }

  @override
  String get errUnexpected => '式が完成していません。';

  @override
  String get errDivisionByZero => '0で割っています。';

  @override
  String get errNonIntegerDivision => 'このレベルでは、割り算の結果は整数でなければなりません。';

  @override
  String get errNegativeRoot => '負の数には実数の平方根がありません。';

  @override
  String get errInvalidFactorial => '階乗は0から17までの整数にしか使えません。';

  @override
  String get errInvalidPower => 'このべき乗には実数の結果がありません。';

  @override
  String get errOverflow => '結果が大きすぎます。';

  @override
  String errNotAllowed(String symbol) {
    return 'このレベルでは演算子 $symbol は使えません。';
  }

  @override
  String get skipDialogTitle => 'プレートをスキップしました';

  @override
  String get skipSolutionIntro => '解答の一例：';

  @override
  String get continueLabel => '続ける';

  @override
  String get close => '閉じる';

  @override
  String get cancel => 'キャンセル';

  @override
  String get loadingPlate => 'プレートを選んでいます…';

  @override
  String get loadingData => '読み込み中…';

  @override
  String get loadError => 'クラウドからデータを読み込めませんでした。';

  @override
  String get retry => '再試行';

  @override
  String get allSolved => 'このレベルのプレートをすべて解きました！';

  @override
  String get scoreLabel => 'ポイント';

  @override
  String get solvedLabel => '解いた数';

  @override
  String get skippedLabel => 'スキップ';

  @override
  String get progressTitle => '進捗';

  @override
  String get solvedPlatesTitle => '解いたプレート';

  @override
  String get noSolvedYet => 'まだ解いたプレートはありません。さあ、遊ぼう！';

  @override
  String get rankingTitle => 'ランキング';

  @override
  String get rankingEmpty => 'まだスコアがありません。';

  @override
  String get rankingYou => 'あなた';

  @override
  String get anonymousPlayer => 'プレイヤー';

  @override
  String get refresh => '更新';

  @override
  String get settingsTitle => '設定';

  @override
  String get appearanceSection => '外観';

  @override
  String get themeMode => 'テーマ';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get fontSize => '文字の大きさ';

  @override
  String get fontFamily => 'フォント';

  @override
  String get fontPreview => 'プレビュー：(5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'テーマの色';

  @override
  String get customColor => 'カスタム色';

  @override
  String get presetThemes => 'おすすめテーマ';

  @override
  String get presetOcean => 'オーシャン';

  @override
  String get presetForest => 'フォレスト';

  @override
  String get presetSunset => 'サンセット';

  @override
  String get presetLavender => 'ラベンダー';

  @override
  String get presetGraphite => 'グラファイト';

  @override
  String get soundSection => 'サウンド';

  @override
  String get soundEffects => '効果音';

  @override
  String get soundEffectsSubtitle => '最初はオフ';

  @override
  String get languageSection => '言語';

  @override
  String get accountSection => 'アカウント';

  @override
  String signedInAs(String email) {
    return '$email でログイン中';
  }

  @override
  String get signOut => 'ログアウト';

  @override
  String get manageAccount => 'アカウントを管理';

  @override
  String get chooseAvatar => 'アバターを選ぶ';

  @override
  String avatarLabel(int number) {
    return 'アバター $number';
  }

  @override
  String get avatarSaveFailed => 'クラウドに保存できませんでした。アバターはこの端末にのみ保存されました。';

  @override
  String get resetSettings => '初期設定に戻す';

  @override
  String get helpTitle => '遊び方';

  @override
  String get helpGoalTitle => '目的';

  @override
  String get helpGoal =>
      '各プレートには4つの数字があります。順番を変えずに演算子を入れ、= を置いて正しい等式を作ります。例：8131 なら √(8 + 1) = 3 ** 1。';

  @override
  String get helpHowTitle => '作り方';

  @override
  String get helpHow =>
      '行のピースをタップすると、タップした側にカーソル（色の付いた線）が移ります。続けてキーパッドの演算子をタップすると、そこに挿入されます。カーソルは先に進むので、続けて何個も入れられます。⌫ 削除はカーソルの左の演算子を、クリアはすべての演算子を取り除きます。ドラッグもできます：演算子を2つのピースの間に置く、= をドラッグして動かす、演算子を行の外にドラッグして取り除く。';

  @override
  String get helpScaleTitle => 'てんびん';

  @override
  String get helpScale => 'てんびんは両辺の値を示します。つり合えば等式は正解です。チェックをタップして得点しましょう。';

  @override
  String get helpRulesTitle => 'ルール';

  @override
  String get helpRules =>
      '数字はつなげられず（1と2で12にはなりません）、すべて使う必要があります。結果が整数でない割り算を使えるのは「やさしい」レベルだけです。';

  @override
  String get helpOrderTitle => '計算の順序';

  @override
  String get helpOrder =>
      '* と / は + と − より先に計算します。数字の前の √、∛、− はすぐ後の数字（またはかっこ）だけにかかります：−3**2 = (−3)**2 = 9、√9! = (√9)! = 6。! はすぐ前の数字（またはかっこ）だけにかかります：2*3! = 2*(3!) = 12。順序を変えるにはかっこを使います：−(3**2) = −9。';

  @override
  String get helpSkipTitle => 'スキップ';

  @override
  String get helpSkip =>
      'プレートが難しすぎる？スキップをタップすると解答の一例が見られ、別のプレートになります。解いたプレートは二度と出ません。';

  @override
  String get helpLevelsTitle => 'レベル';

  @override
  String get helpKeyboardTitle => 'キーボード';

  @override
  String get helpKeyboard =>
      'パソコンでは演算子を入力できます：+ - *（または x）/ ( ) ! ^（べき乗）|（絶対値）、r（√）、c（∛）、[ ]（切り捨て）、波かっこ（切り上げ）。Backspace で削除、矢印キーでカーソル移動、Enter で式をチェックします（正解後は次のプレートへ）。';

  @override
  String get opSqrt => '平方根';

  @override
  String get opCbrt => '立方根';

  @override
  String get opFact => '階乗';

  @override
  String get opPow => 'べき乗';

  @override
  String get opAbs => '絶対値';

  @override
  String get opFloor => '切り捨て';

  @override
  String get opCeil => '切り上げ';

  @override
  String get modeLabel => 'ゲームモード';

  @override
  String get modeRandom => 'ランダム';

  @override
  String get modeSpecific => '指定';

  @override
  String get modeAdventure => 'アドベンチャー';

  @override
  String get correctRepeated => '正解！このプレートは解いたことがあるので、ポイントはありません。';

  @override
  String get specificTitle => 'プレートを選ぶ';

  @override
  String get specificPrompt => '解きたいプレートの4つの数字を入力してください。';

  @override
  String get specificField => 'プレートの数字';

  @override
  String get specificPlay => 'プレイ';

  @override
  String get specificInvalid => '数字をちょうど4つ入力してください。';

  @override
  String specificUnsolvable(String level) {
    return 'このプレートは「$level」レベルでは解けません。別のレベルか別のプレートを試してください。';
  }

  @override
  String get specificAlreadySolved => 'このプレートはすでに解いています。もう一度遊べますが、ポイントはありません。';

  @override
  String get changePlate => 'プレートを変える';

  @override
  String get moneyLabel => 'コイン';

  @override
  String get adventureSolvedLabel => 'プレート';

  @override
  String get adventurePotLabel => '賞金';

  @override
  String get adventureIntroTitle => 'アドベンチャーモード';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return '最初は $money コインと + − × ÷ とかっこだけで始まります。正解するたびにコインがもらえ、速いほど賞金が大きくなります。間違ったチェックは $penalty、スキップは $skip かかります。上級の演算子を買うと楽になります。コインがなくなるとアドベンチャーは終わりです。';
  }

  @override
  String get adventureStart => 'アドベンチャーを始める';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ベスト：$count枚',
      zero: 'ベスト：0枚',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name：ロック中、$price コイン';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '$symbol を買いますか？';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return '$price コインで、このアドベンチャーの終わりまで使えます。所持コインは $money です。';
  }

  @override
  String get adventureBuy => '買う';

  @override
  String adventureCantAfford(int missing) {
    return 'コインが足りません：あと $missing 必要です。';
  }

  @override
  String rewardMessage(int coins) {
    return '正解！ +$coins コイン';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins コイン';
  }

  @override
  String adventureSkip(int cost) {
    return 'スキップ（−$cost）';
  }

  @override
  String get adventureGiveUp => 'あきらめる';

  @override
  String get adventureGiveUpTitle => 'アドベンチャーをやめますか？';

  @override
  String get adventureGiveUpBody => 'アドベンチャーはここで終わります。解いたプレートはベスト記録に数えられます。';

  @override
  String get adventureOverTitle => 'アドベンチャー終了';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚のプレートを解きました。',
      zero: '解いたプレートはありません。',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => '新記録！';

  @override
  String get adventureRestart => '新しいアドベンチャー';

  @override
  String get statAdventureBest => 'アドベンチャーのベスト';

  @override
  String get helpModesTitle => 'モード';

  @override
  String get helpModes =>
      'ランダム：まだ解いていないプレートから選ばれます。指定：解きたいプレートを入力します。アドベンチャー：コインと基本の演算子で始め、解くとコインが増え、間違いやスキップで減ります。上級の演算子も買えます。コインがなくなるとゲームオーバーです。';

  @override
  String get difficultyLabel => 'プレートの難易度';

  @override
  String get difficultyShort => 'プレート';

  @override
  String get difficultyAny => 'すべて';

  @override
  String get difficultyEasy => 'やさしい';

  @override
  String get difficultyIntermediate => 'ふつう';

  @override
  String get difficultyHard => 'むずかしい';

  @override
  String get difficultyVeryHard => 'とてもむずかしい';

  @override
  String get difficultyHardest => '最難関';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'ボーナス +$bonus',
      zero: 'ボーナスなし',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return '$levelレベルで解ける難易度「$difficulty」のプレートはもうありません。別の難易度かレベルを選んでください。';
  }

  @override
  String get helpDifficultyTitle => 'プレートの難易度';

  @override
  String get helpDifficulty =>
      '使える演算子を決めるレベルとは別に、各プレートには答えの見つけにくさに応じた難易度があります：やさしい、ふつう、むずかしい、とてもむずかしい、最難関。プレートの横のバッジが難易度を示し、ランダムモードでは出てくるプレートの難易度を選べます。難しいプレートほどボーナス点がもらえます：ふつう +1、むずかしい +2、とてもむずかしい +3、最難関 +5。';
}
