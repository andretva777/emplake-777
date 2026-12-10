// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'Użyj czterech cyfr z tablicy rejestracyjnej, aby ułożyć prawdziwą równość.';

  @override
  String get groupMembersTitle => 'Członkowie grupy';

  @override
  String get languageLabel => 'Język';

  @override
  String get navGame => 'Gra';

  @override
  String get navProgress => 'Postępy';

  @override
  String get navHelp => 'Pomoc';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get levelLabel => 'Poziom';

  @override
  String get levelEasy => 'Łatwy';

  @override
  String get levelIntermediate => 'Średni';

  @override
  String get levelAdvanced => 'Zaawansowany';

  @override
  String get levelHard => 'Trudny';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points punktów za tablicę',
      few: '$points punkty za tablicę',
      one: '$points punkt za tablicę',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'BRAZYLIA';

  @override
  String get leftSide => 'Lewa strona';

  @override
  String get rightSide => 'Prawa strona';

  @override
  String get formulaLabel => 'Wzór';

  @override
  String get operatorsLabel => 'Operatory';

  @override
  String get editHint =>
      'Dotknij między elementami, aby ustawić kursor, a potem dotknij operatora, aby go tam wstawić (albo przeciągnij operator do wiersza).';

  @override
  String get verify => 'Sprawdź';

  @override
  String get skip => 'Pomiń';

  @override
  String get nextPlate => 'Następna tablica';

  @override
  String get clear => 'Wyczyść';

  @override
  String get deleteOperator => 'Usuń';

  @override
  String get moveLeft => 'Przesuń w lewo';

  @override
  String get moveRight => 'Przesuń w prawo';

  @override
  String get removeOperator => 'Odłóż na klawiaturę';

  @override
  String get soundOn => 'Dźwięk włączony';

  @override
  String get soundOff => 'Dźwięk wyłączony';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Dobrze! +$points punktów',
      few: 'Dobrze! +$points punkty',
      one: 'Dobrze! +$points punkt',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'Strony są różne: $left ≠ $right';
  }

  @override
  String get saveError =>
      'Nie udało się zapisać w chmurze. Sprawdź połączenie.';

  @override
  String get errEmptySide =>
      'Każda strona znaku równości potrzebuje co najmniej jednej cyfry.';

  @override
  String get errMissingOperator =>
      'Między dwiema wartościami brakuje operatora (cyfr nie można sklejać).';

  @override
  String get errMissingOperand =>
      'Jest operator, który nie ma na czym działać.';

  @override
  String errUnbalanced(String symbol) {
    return 'Symbolowi $symbol brakuje pary.';
  }

  @override
  String get errUnexpected => 'Wyrażenie jest niepełne.';

  @override
  String get errDivisionByZero => 'Dzielenie przez zero.';

  @override
  String get errNonIntegerDivision =>
      'Na tym poziomie dzielenie musi dawać wynik całkowity.';

  @override
  String get errNegativeRoot =>
      'Liczba ujemna nie ma rzeczywistego pierwiastka kwadratowego.';

  @override
  String get errInvalidFactorial =>
      'Silnia działa tylko dla liczb całkowitych od 0 do 17.';

  @override
  String get errInvalidPower => 'Ta potęga nie ma rzeczywistego wyniku.';

  @override
  String get errOverflow => 'Wynik jest za duży.';

  @override
  String errNotAllowed(String symbol) {
    return 'Operator $symbol jest niedozwolony na tym poziomie.';
  }

  @override
  String get skipDialogTitle => 'Tablica pominięta';

  @override
  String get skipSolutionIntro => 'Jedno z możliwych rozwiązań:';

  @override
  String get continueLabel => 'Dalej';

  @override
  String get close => 'Zamknij';

  @override
  String get cancel => 'Anuluj';

  @override
  String get loadingPlate => 'Losowanie tablicy…';

  @override
  String get loadingData => 'Wczytywanie…';

  @override
  String get loadError => 'Nie udało się wczytać twoich danych z chmury.';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get allSolved => 'Rozwiązano wszystkie tablice na tym poziomie!';

  @override
  String get scoreLabel => 'Punkty';

  @override
  String get solvedLabel => 'Rozwiązane';

  @override
  String get skippedLabel => 'Pominięte';

  @override
  String get progressTitle => 'Postępy';

  @override
  String get solvedPlatesTitle => 'Rozwiązane tablice';

  @override
  String get noSolvedYet => 'Nie rozwiązano jeszcze żadnej tablicy. Do gry!';

  @override
  String get rankingTitle => 'Ranking';

  @override
  String get rankingEmpty => 'Brak wyników.';

  @override
  String get rankingYou => 'ty';

  @override
  String get anonymousPlayer => 'Gracz';

  @override
  String get refresh => 'Odśwież';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get appearanceSection => 'Wygląd';

  @override
  String get themeMode => 'Motyw';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get fontSize => 'Rozmiar czcionki';

  @override
  String get fontFamily => 'Krój czcionki';

  @override
  String get fontPreview => 'Podgląd: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'Kolor motywu';

  @override
  String get customColor => 'Własny kolor';

  @override
  String get presetThemes => 'Gotowe motywy';

  @override
  String get presetOcean => 'Ocean';

  @override
  String get presetForest => 'Las';

  @override
  String get presetSunset => 'Zachód słońca';

  @override
  String get presetLavender => 'Lawenda';

  @override
  String get presetGraphite => 'Grafit';

  @override
  String get soundSection => 'Dźwięk';

  @override
  String get soundEffects => 'Efekty dźwiękowe';

  @override
  String get soundEffectsSubtitle => 'Domyślnie wyłączone';

  @override
  String get languageSection => 'Język';

  @override
  String get accountSection => 'Konto';

  @override
  String signedInAs(String email) {
    return 'Zalogowano jako $email';
  }

  @override
  String get signOut => 'Wyloguj';

  @override
  String get manageAccount => 'Zarządzaj kontem';

  @override
  String get chooseAvatar => 'Wybierz awatar';

  @override
  String avatarLabel(int number) {
    return 'Awatar $number';
  }

  @override
  String get avatarSaveFailed =>
      'Nie udało się zapisać w chmurze. Awatar zapisano tylko na tym urządzeniu.';

  @override
  String get resetSettings => 'Przywróć domyślne';

  @override
  String get helpTitle => 'Jak grać';

  @override
  String get helpGoalTitle => 'Cel';

  @override
  String get helpGoal =>
      'Każda tablica ma 4 cyfry. Nie zmieniając ich kolejności, wstaw operatory i postaw znak =, aby ułożyć prawdziwą równość. Przykład: dla 8131, √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'Układanie';

  @override
  String get helpHow =>
      'Dotknij elementu wiersza, aby ustawić kursor (kolorową kreskę) po dotkniętej stronie, a potem dotknij operatora na klawiaturze, aby go tam wstawić; kursor przesuwa się dalej, więc możesz wstawić kilka po kolei. ⌫ Usuń usuwa operator na lewo od kursora, a Wyczyść usuwa wszystkie. Możesz też przeciągać: upuść operator między dwoma elementami, przeciągnij znak =, aby go przesunąć, albo wyciągnij operator z wiersza, aby go usunąć.';

  @override
  String get helpScaleTitle => 'Waga';

  @override
  String get helpScale =>
      'Waga pokazuje wartość każdej strony. Gdy jest w równowadze, równość jest prawdziwa: dotknij Sprawdź, aby zdobyć punkty.';

  @override
  String get helpRulesTitle => 'Zasady';

  @override
  String get helpRules =>
      'Cyfr nie można sklejać (1 i 2 nie dają 12) i trzeba użyć wszystkich. Tylko poziom Łatwy dopuszcza dzielenie z wynikiem niecałkowitym.';

  @override
  String get helpOrderTitle => 'Kolejność działań';

  @override
  String get helpOrder =>
      '* i / wykonuje się przed + i −. √, ∛ oraz − przed liczbą dotyczą tylko liczby (lub nawiasu) tuż za nimi: −3**2 = (−3)**2 = 9 i √9! = (√9)! = 6. ! dotyczy tylko liczby (lub nawiasu) tuż przed nim: 2*3! = 2*(3!) = 12. Nawiasy zmieniają kolejność: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'Pomijanie';

  @override
  String get helpSkip =>
      'Tablica za trudna? Dotknij Pomiń, aby zobaczyć możliwe rozwiązanie i dostać inną tablicę. Rozwiązane tablice już nie wracają.';

  @override
  String get helpLevelsTitle => 'Poziomy';

  @override
  String get helpKeyboardTitle => 'Klawiatura';

  @override
  String get helpKeyboard =>
      'Na komputerze wpisuj operatory: + - * (lub x) / ( ) ! ^ (potęga) | (wartość bezwzględna), r (√), c (∛), [ ] (podłoga) i nawiasy klamrowe (sufit). Backspace usuwa, strzałki przesuwają kursor, a Enter sprawdza równanie (i po dobrej odpowiedzi przechodzi do następnej tablicy).';

  @override
  String get opSqrt => 'pierwiastek kwadratowy';

  @override
  String get opCbrt => 'pierwiastek sześcienny';

  @override
  String get opFact => 'silnia';

  @override
  String get opPow => 'potęga';

  @override
  String get opAbs => 'wartość bezwzględna';

  @override
  String get opFloor => 'podłoga';

  @override
  String get opCeil => 'sufit';

  @override
  String get modeLabel => 'Tryb gry';

  @override
  String get modeRandom => 'Losowy';

  @override
  String get modeSpecific => 'Wybrany';

  @override
  String get modeAdventure => 'Przygoda';

  @override
  String get correctRepeated =>
      'Dobrze! Ta tablica była już rozwiązana, więc nie daje punktów.';

  @override
  String get specificTitle => 'Wybierz tablicę';

  @override
  String get specificPrompt => 'Wpisz 4 cyfry tablicy, którą chcesz rozwiązać.';

  @override
  String get specificField => 'Cyfry tablicy';

  @override
  String get specificPlay => 'Graj';

  @override
  String get specificInvalid => 'Wpisz dokładnie 4 cyfry.';

  @override
  String specificUnsolvable(String level) {
    return 'Ta tablica nie ma rozwiązania na poziomie $level. Spróbuj innego poziomu lub innej tablicy.';
  }

  @override
  String get specificAlreadySolved =>
      'Ta tablica jest już rozwiązana: możesz zagrać ponownie, ale bez punktów.';

  @override
  String get changePlate => 'Zmień tablicę';

  @override
  String get moneyLabel => 'Monety';

  @override
  String get adventureSolvedLabel => 'Tablice';

  @override
  String get adventurePotLabel => 'Nagroda';

  @override
  String get adventureIntroTitle => 'Tryb przygody';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'Zaczynasz z $money monetami i tylko + − × ÷ oraz nawiasami. Każda dobra odpowiedź daje monety, a im szybciej, tym większa nagroda. Błędne sprawdzenie kosztuje $penalty, a pominięcie $skip. Kupuj zaawansowane operatory, aby było łatwiej. Gdy skończą się monety, przygoda się kończy.';
  }

  @override
  String get adventureStart => 'Rozpocznij przygodę';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rekord: $count tablic',
      few: 'Rekord: $count tablice',
      one: 'Rekord: $count tablica',
      zero: 'Rekord: brak tablic',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: zablokowany, kosztuje $price monet';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return 'Kupić $symbol?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'Kosztuje $price monet i pozostaje odblokowany do końca tej przygody. Masz $money.';
  }

  @override
  String get adventureBuy => 'Kup';

  @override
  String adventureCantAfford(int missing) {
    return 'Za mało monet: brakuje $missing.';
  }

  @override
  String rewardMessage(int coins) {
    return 'Dobrze! +$coins monet';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins monet';
  }

  @override
  String adventureSkip(int cost) {
    return 'Pomiń (−$cost)';
  }

  @override
  String get adventureGiveUp => 'Poddaj się';

  @override
  String get adventureGiveUpTitle => 'Przerwać przygodę?';

  @override
  String get adventureGiveUpBody =>
      'Przygoda kończy się teraz; rozwiązane tablice liczą się do twojego rekordu.';

  @override
  String get adventureOverTitle => 'Koniec przygody';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiązano $count tablic.',
      few: 'Rozwiązano $count tablice.',
      one: 'Rozwiązano $count tablicę.',
      zero: 'Nie rozwiązano żadnej tablicy.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'Nowy rekord!';

  @override
  String get adventureRestart => 'Nowa przygoda';

  @override
  String get statAdventureBest => 'Rekord w przygodzie';

  @override
  String get helpModesTitle => 'Tryby';

  @override
  String get helpModes =>
      'Losowy: tablice losowane spośród jeszcze nierozwiązanych. Wybrany: wpisujesz tablicę, którą chcesz rozwiązać. Przygoda: zacznij z monetami i podstawowymi operatorami, zdobywaj monety, rozwiązując, trać je za błędy lub pominięcia i kupuj zaawansowane operatory; gdy skończą się monety, gra się kończy.';

  @override
  String get difficultyLabel => 'Trudność tablicy';

  @override
  String get difficultyShort => 'Tablica';

  @override
  String get difficultyAny => 'Dowolna';

  @override
  String get difficultyEasy => 'Łatwa';

  @override
  String get difficultyIntermediate => 'Średnia';

  @override
  String get difficultyHard => 'Trudna';

  @override
  String get difficultyVeryHard => 'Bardzo trudna';

  @override
  String get difficultyHardest => 'Ekstremalna';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: 'premia +$bonus',
      zero: 'bez premii',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'Nie ma już tablic o trudności $difficulty z rozwiązaniem na poziomie $level. Wybierz inną trudność lub poziom.';
  }

  @override
  String get helpDifficultyTitle => 'Trudność tablicy';

  @override
  String get helpDifficulty =>
      'Oprócz poziomu, który określa dozwolone operatory, każda tablica ma trudność zależną od tego, jak trudno znaleźć rozwiązanie: łatwa, średnia, trudna, bardzo trudna lub ekstremalna. Plakietka obok tablicy pokazuje jej trudność, a w trybie losowym możesz wybrać trudność losowanych tablic. Trudniejsze tablice dają dodatkowe punkty: +1 średnia, +2 trudna, +3 bardzo trudna i +5 ekstremalna.';
}
