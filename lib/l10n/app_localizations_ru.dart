// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'Составьте верное равенство из четырёх цифр номерного знака.';

  @override
  String get groupMembersTitle => 'Участники группы';

  @override
  String get languageLabel => 'Язык';

  @override
  String get navGame => 'Игра';

  @override
  String get navProgress => 'Прогресс';

  @override
  String get navHelp => 'Помощь';

  @override
  String get navSettings => 'Настройки';

  @override
  String get levelLabel => 'Уровень';

  @override
  String get levelEasy => 'Лёгкий';

  @override
  String get levelIntermediate => 'Средний';

  @override
  String get levelAdvanced => 'Продвинутый';

  @override
  String get levelHard => 'Сложный';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points очков за номер',
      few: '$points очка за номер',
      one: '$points очко за номер',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'БРАЗИЛИЯ';

  @override
  String get leftSide => 'Левая часть';

  @override
  String get rightSide => 'Правая часть';

  @override
  String get formulaLabel => 'Формула';

  @override
  String get operatorsLabel => 'Операторы';

  @override
  String get editHint =>
      'Коснитесь между фишками, чтобы поставить курсор, затем коснитесь оператора, чтобы вставить его туда (или перетащите оператор в строку).';

  @override
  String get verify => 'Проверить';

  @override
  String get skip => 'Пропустить';

  @override
  String get nextPlate => 'Следующий номер';

  @override
  String get clear => 'Очистить';

  @override
  String get deleteOperator => 'Удалить';

  @override
  String get moveLeft => 'Сдвинуть влево';

  @override
  String get moveRight => 'Сдвинуть вправо';

  @override
  String get removeOperator => 'Вернуть на клавиатуру';

  @override
  String get soundOn => 'Звук включён';

  @override
  String get soundOff => 'Звук выключен';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Верно! +$points очков',
      few: 'Верно! +$points очка',
      one: 'Верно! +$points очко',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'Части не равны: $left ≠ $right';
  }

  @override
  String get saveError =>
      'Не удалось сохранить в облаке. Проверьте подключение.';

  @override
  String get errEmptySide =>
      'В каждой части равенства должна быть хотя бы одна цифра.';

  @override
  String get errMissingOperator =>
      'Между двумя значениями не хватает оператора (цифры нельзя склеивать).';

  @override
  String get errMissingOperand =>
      'У оператора нет значения, к которому он применяется.';

  @override
  String errUnbalanced(String symbol) {
    return 'У символа $symbol нет пары.';
  }

  @override
  String get errUnexpected => 'Выражение не закончено.';

  @override
  String get errDivisionByZero => 'Деление на ноль.';

  @override
  String get errNonIntegerDivision =>
      'На этом уровне деление должно давать целый результат.';

  @override
  String get errNegativeRoot =>
      'У отрицательного числа нет вещественного квадратного корня.';

  @override
  String get errInvalidFactorial =>
      'Факториал определён только для целых чисел от 0 до 17.';

  @override
  String get errInvalidPower => 'У этой степени нет вещественного результата.';

  @override
  String get errOverflow => 'Результат слишком большой.';

  @override
  String errNotAllowed(String symbol) {
    return 'Оператор $symbol на этом уровне запрещён.';
  }

  @override
  String get skipDialogTitle => 'Номер пропущен';

  @override
  String get skipSolutionIntro => 'Одно из возможных решений:';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get close => 'Закрыть';

  @override
  String get cancel => 'Отмена';

  @override
  String get loadingPlate => 'Выбираем номер…';

  @override
  String get loadingData => 'Загрузка…';

  @override
  String get loadError => 'Не удалось загрузить ваши данные из облака.';

  @override
  String get retry => 'Повторить';

  @override
  String get allSolved => 'Вы решили все номера этого уровня!';

  @override
  String get scoreLabel => 'Очки';

  @override
  String get solvedLabel => 'Решено';

  @override
  String get skippedLabel => 'Пропущено';

  @override
  String get progressTitle => 'Прогресс';

  @override
  String get solvedPlatesTitle => 'Решённые номера';

  @override
  String get noSolvedYet => 'Пока нет решённых номеров. Вперёд!';

  @override
  String get rankingTitle => 'Рейтинг';

  @override
  String get rankingEmpty => 'Пока нет очков.';

  @override
  String get rankingYou => 'вы';

  @override
  String get anonymousPlayer => 'Игрок';

  @override
  String get refresh => 'Обновить';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get appearanceSection => 'Оформление';

  @override
  String get themeMode => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get fontSize => 'Размер шрифта';

  @override
  String get fontFamily => 'Шрифт';

  @override
  String get fontPreview => 'Пример: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'Цвет темы';

  @override
  String get customColor => 'Свой цвет';

  @override
  String get presetThemes => 'Готовые темы';

  @override
  String get presetOcean => 'Океан';

  @override
  String get presetForest => 'Лес';

  @override
  String get presetSunset => 'Закат';

  @override
  String get presetLavender => 'Лаванда';

  @override
  String get presetGraphite => 'Графит';

  @override
  String get soundSection => 'Звук';

  @override
  String get soundEffects => 'Звуковые эффекты';

  @override
  String get soundEffectsSubtitle => 'По умолчанию выключены';

  @override
  String get languageSection => 'Язык';

  @override
  String get accountSection => 'Аккаунт';

  @override
  String signedInAs(String email) {
    return 'Вы вошли как $email';
  }

  @override
  String get signOut => 'Выйти';

  @override
  String get manageAccount => 'Управление аккаунтом';

  @override
  String get chooseAvatar => 'Выберите аватар';

  @override
  String avatarLabel(int number) {
    return 'Аватар $number';
  }

  @override
  String get avatarSaveFailed =>
      'Не удалось сохранить в облаке. Аватар сохранён только на этом устройстве.';

  @override
  String get resetSettings => 'Сбросить настройки';

  @override
  String get helpTitle => 'Как играть';

  @override
  String get helpGoalTitle => 'Цель';

  @override
  String get helpGoal =>
      'В каждом номере 4 цифры. Не меняя их порядок, вставьте операторы и поставьте знак =, чтобы получилось верное равенство. Пример: для 8131, √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'Как составлять';

  @override
  String get helpHow =>
      'Коснитесь фишки в строке, чтобы поставить курсор (цветную черту) с той стороны, где коснулись, затем коснитесь оператора на клавиатуре, чтобы вставить его туда; курсор сдвигается дальше, так что можно вставить несколько подряд. ⌫ Удалить убирает оператор слева от курсора, а Очистить убирает все. Можно и перетаскивать: опустите оператор между двумя фишками, перетащите знак =, чтобы переместить его, или вытащите оператор из строки, чтобы убрать его.';

  @override
  String get helpScaleTitle => 'Весы';

  @override
  String get helpScale =>
      'Весы показывают значение каждой части. Когда они уравновешены, равенство верное: нажмите Проверить, чтобы получить очки.';

  @override
  String get helpRulesTitle => 'Правила';

  @override
  String get helpRules =>
      'Цифры нельзя склеивать (1 и 2 не дают 12), и нужно использовать все. Только на лёгком уровне деление может давать нецелый результат.';

  @override
  String get helpOrderTitle => 'Порядок действий';

  @override
  String get helpOrder =>
      '* и / выполняются раньше + и −. √, ∛ и − перед числом относятся только к числу (или скобке) сразу после них: −3**2 = (−3)**2 = 9 и √9! = (√9)! = 6. ! относится только к числу (или скобке) сразу перед ним: 2*3! = 2*(3!) = 12. Чтобы изменить порядок, используйте скобки: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'Пропуск';

  @override
  String get helpSkip =>
      'Номер слишком сложный? Нажмите Пропустить, чтобы увидеть возможное решение и получить другой номер. Решённые номера больше не попадаются.';

  @override
  String get helpLevelsTitle => 'Уровни';

  @override
  String get helpKeyboardTitle => 'Клавиатура';

  @override
  String get helpKeyboard =>
      'На компьютере вводите операторы: + - * (или x) / ( ) ! ^ (степень) | (модуль), r (√), c (∛), [ ] (округление вниз) и фигурные скобки (округление вверх). Backspace удаляет, стрелки двигают курсор, а Enter проверяет равенство (и после верного ответа переходит к следующему номеру).';

  @override
  String get opSqrt => 'квадратный корень';

  @override
  String get opCbrt => 'кубический корень';

  @override
  String get opFact => 'факториал';

  @override
  String get opPow => 'степень';

  @override
  String get opAbs => 'модуль';

  @override
  String get opFloor => 'округление вниз';

  @override
  String get opCeil => 'округление вверх';

  @override
  String get modeLabel => 'Режим игры';

  @override
  String get modeRandom => 'Случайный';

  @override
  String get modeSpecific => 'Выбранный';

  @override
  String get modeAdventure => 'Приключение';

  @override
  String get correctRepeated =>
      'Верно! Этот номер уже был решён, поэтому очков нет.';

  @override
  String get specificTitle => 'Выберите номер';

  @override
  String get specificPrompt => 'Введите 4 цифры номера, который хотите решить.';

  @override
  String get specificField => 'Цифры номера';

  @override
  String get specificPlay => 'Играть';

  @override
  String get specificInvalid => 'Введите ровно 4 цифры.';

  @override
  String specificUnsolvable(String level) {
    return 'У этого номера нет решения на уровне «$level». Попробуйте другой уровень или другой номер.';
  }

  @override
  String get specificAlreadySolved =>
      'Этот номер уже решён: можно сыграть снова, но без очков.';

  @override
  String get changePlate => 'Сменить номер';

  @override
  String get moneyLabel => 'Монеты';

  @override
  String get adventureSolvedLabel => 'Номера';

  @override
  String get adventurePotLabel => 'Приз';

  @override
  String get adventureIntroTitle => 'Режим приключения';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'Вы начинаете с $money монетами и только + − × ÷ и скобками. Каждый верный ответ приносит монеты, и чем быстрее, тем больше приз. Неверная проверка стоит $penalty, пропуск — $skip. Покупайте продвинутые операторы, чтобы было проще. Если монеты кончатся, приключение окончено.';
  }

  @override
  String get adventureStart => 'Начать приключение';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Рекорд: $count номеров',
      few: 'Рекорд: $count номера',
      one: 'Рекорд: $count номер',
      zero: 'Рекорд: нет номеров',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: закрыт, стоит $price монет';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return 'Купить $symbol?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'Стоит $price монет и остаётся открытым до конца этого приключения. У вас $money.';
  }

  @override
  String get adventureBuy => 'Купить';

  @override
  String adventureCantAfford(int missing) {
    return 'Не хватает монет: нужно ещё $missing.';
  }

  @override
  String rewardMessage(int coins) {
    return 'Верно! +$coins монет';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins монет';
  }

  @override
  String adventureSkip(int cost) {
    return 'Пропустить (−$cost)';
  }

  @override
  String get adventureGiveUp => 'Сдаться';

  @override
  String get adventureGiveUpTitle => 'Завершить приключение?';

  @override
  String get adventureGiveUpBody =>
      'Приключение закончится сейчас; решённые номера пойдут в ваш рекорд.';

  @override
  String get adventureOverTitle => 'Приключение окончено';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вы решили $count номеров.',
      few: 'Вы решили $count номера.',
      one: 'Вы решили $count номер.',
      zero: 'Ни одного номера не решено.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'Новый рекорд!';

  @override
  String get adventureRestart => 'Новое приключение';

  @override
  String get statAdventureBest => 'Рекорд в приключении';

  @override
  String get helpModesTitle => 'Режимы';

  @override
  String get helpModes =>
      'Случайный: номера выбираются из тех, что вы ещё не решили. Выбранный: вы вводите номер, который хотите решить. Приключение: начните с монетами и базовыми операторами, зарабатывайте монеты решениями, теряйте их за ошибки и пропуски и покупайте продвинутые операторы; если монеты кончатся, игра окончена.';

  @override
  String get difficultyLabel => 'Сложность номера';

  @override
  String get difficultyShort => 'Номер';

  @override
  String get difficultyAny => 'Любая';

  @override
  String get difficultyEasy => 'Лёгкая';

  @override
  String get difficultyIntermediate => 'Средняя';

  @override
  String get difficultyHard => 'Сложная';

  @override
  String get difficultyVeryHard => 'Очень сложная';

  @override
  String get difficultyHardest => 'Экстремальная';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'бонус +$bonus',
      zero: 'без бонуса',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'Номеров сложности «$difficulty» с решением на уровне «$level» больше нет. Выберите другую сложность или уровень.';
  }

  @override
  String get helpDifficultyTitle => 'Сложность номера';

  @override
  String get helpDifficulty =>
      'Помимо уровня, который задаёт допустимые операторы, у каждого номера есть сложность — насколько трудно найти решение: лёгкая, средняя, сложная, очень сложная или экстремальная. Значок рядом с номером показывает его сложность, а в случайном режиме можно выбрать сложность выпадающих номеров. Более сложные номера приносят дополнительные очки: +1 средняя, +2 сложная, +3 очень сложная и +5 экстремальная.';
}
