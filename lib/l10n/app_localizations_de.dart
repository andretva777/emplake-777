// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'Bilde mit den vier Ziffern des Kennzeichens eine wahre Gleichung.';

  @override
  String get groupMembersTitle => 'Gruppenmitglieder';

  @override
  String get languageLabel => 'Sprache';

  @override
  String get navGame => 'Spiel';

  @override
  String get navProgress => 'Fortschritt';

  @override
  String get navHelp => 'Hilfe';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get levelLabel => 'Stufe';

  @override
  String get levelEasy => 'Leicht';

  @override
  String get levelIntermediate => 'Mittel';

  @override
  String get levelAdvanced => 'Fortgeschritten';

  @override
  String get levelHard => 'Schwer';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points Punkte pro Kennzeichen',
      one: '$points Punkt pro Kennzeichen',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'BRASILIEN';

  @override
  String get leftSide => 'Linke Seite';

  @override
  String get rightSide => 'Rechte Seite';

  @override
  String get formulaLabel => 'Formel';

  @override
  String get operatorsLabel => 'Operatoren';

  @override
  String get editHint =>
      'Tippe zwischen die Teile, um den Cursor zu setzen, und tippe dann auf einen Operator, um ihn dort einzufügen (oder ziehe den Operator in die Zeile).';

  @override
  String get verify => 'Prüfen';

  @override
  String get skip => 'Überspringen';

  @override
  String get nextPlate => 'Nächstes Kennzeichen';

  @override
  String get clear => 'Leeren';

  @override
  String get deleteOperator => 'Löschen';

  @override
  String get moveLeft => 'Nach links';

  @override
  String get moveRight => 'Nach rechts';

  @override
  String get removeOperator => 'Zurück zur Tastatur';

  @override
  String get soundOn => 'Ton an';

  @override
  String get soundOff => 'Ton aus';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Richtig! +$points Punkte',
      one: 'Richtig! +$points Punkt',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'Die Seiten sind verschieden: $left ≠ $right';
  }

  @override
  String get saveError =>
      'Speichern in der Cloud nicht möglich. Prüfe deine Verbindung.';

  @override
  String get errEmptySide =>
      'Jede Seite des Gleichheitszeichens braucht mindestens eine Ziffer.';

  @override
  String get errMissingOperator =>
      'Zwischen zwei Werten fehlt ein Operator (Ziffern dürfen nicht zusammengefügt werden).';

  @override
  String get errMissingOperand =>
      'Ein Operator hat nichts, worauf er wirken kann.';

  @override
  String errUnbalanced(String symbol) {
    return 'Dem Symbol $symbol fehlt sein Gegenstück.';
  }

  @override
  String get errUnexpected => 'Der Ausdruck ist unvollständig.';

  @override
  String get errDivisionByZero => 'Division durch null.';

  @override
  String get errNonIntegerDivision =>
      'Auf dieser Stufe müssen Divisionen ein ganzzahliges Ergebnis haben.';

  @override
  String get errNegativeRoot =>
      'Eine negative Zahl hat keine reelle Quadratwurzel.';

  @override
  String get errInvalidFactorial =>
      'Die Fakultät gibt es nur für ganze Zahlen von 0 bis 17.';

  @override
  String get errInvalidPower => 'Diese Potenz hat kein reelles Ergebnis.';

  @override
  String get errOverflow => 'Das Ergebnis ist zu groß.';

  @override
  String errNotAllowed(String symbol) {
    return 'Der Operator $symbol ist auf dieser Stufe nicht erlaubt.';
  }

  @override
  String get skipDialogTitle => 'Kennzeichen übersprungen';

  @override
  String get skipSolutionIntro => 'Eine mögliche Lösung war:';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get close => 'Schließen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get loadingPlate => 'Kennzeichen wird gezogen…';

  @override
  String get loadingData => 'Wird geladen…';

  @override
  String get loadError =>
      'Deine Daten konnten nicht aus der Cloud geladen werden.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get allSolved => 'Du hast alle Kennzeichen dieser Stufe gelöst!';

  @override
  String get scoreLabel => 'Punkte';

  @override
  String get solvedLabel => 'Gelöst';

  @override
  String get skippedLabel => 'Übersprungen';

  @override
  String get progressTitle => 'Fortschritt';

  @override
  String get solvedPlatesTitle => 'Gelöste Kennzeichen';

  @override
  String get noSolvedYet => 'Noch keine Kennzeichen gelöst. Auf geht’s!';

  @override
  String get rankingTitle => 'Rangliste';

  @override
  String get rankingEmpty => 'Noch keine Punkte.';

  @override
  String get rankingYou => 'du';

  @override
  String get anonymousPlayer => 'Spieler';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get appearanceSection => 'Darstellung';

  @override
  String get themeMode => 'Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get fontSize => 'Schriftgröße';

  @override
  String get fontFamily => 'Schriftart';

  @override
  String get fontPreview => 'Vorschau: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'Designfarbe';

  @override
  String get customColor => 'Eigene Farbe';

  @override
  String get presetThemes => 'Fertige Designs';

  @override
  String get presetOcean => 'Ozean';

  @override
  String get presetForest => 'Wald';

  @override
  String get presetSunset => 'Sonnenuntergang';

  @override
  String get presetLavender => 'Lavendel';

  @override
  String get presetGraphite => 'Graphit';

  @override
  String get soundSection => 'Ton';

  @override
  String get soundEffects => 'Soundeffekte';

  @override
  String get soundEffectsSubtitle => 'Standardmäßig aus';

  @override
  String get languageSection => 'Sprache';

  @override
  String get accountSection => 'Konto';

  @override
  String signedInAs(String email) {
    return 'Angemeldet als $email';
  }

  @override
  String get signOut => 'Abmelden';

  @override
  String get manageAccount => 'Konto verwalten';

  @override
  String get chooseAvatar => 'Wähle deinen Avatar';

  @override
  String avatarLabel(int number) {
    return 'Avatar $number';
  }

  @override
  String get avatarSaveFailed =>
      'Speichern in der Cloud nicht möglich. Der Avatar wurde nur auf diesem Gerät gespeichert.';

  @override
  String get resetSettings => 'Standard wiederherstellen';

  @override
  String get helpTitle => 'So wird gespielt';

  @override
  String get helpGoalTitle => 'Ziel';

  @override
  String get helpGoal =>
      'Jedes Kennzeichen hat 4 Ziffern. Füge, ohne ihre Reihenfolge zu ändern, Operatoren ein und setze das =-Zeichen so, dass eine wahre Gleichung entsteht. Beispiel: mit 8131, √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'Aufbauen';

  @override
  String get helpHow =>
      'Tippe auf ein Teil der Zeile, um den Cursor (den farbigen Strich) auf die angetippte Seite zu setzen, und tippe dann auf einen Operator der Tastatur, um ihn dort einzufügen; der Cursor rückt weiter, so kannst du mehrere hintereinander einfügen. ⌫ Löschen entfernt den Operator links vom Cursor und Leeren entfernt alle. Du kannst auch ziehen: Lege einen Operator zwischen zwei Teile, ziehe das =-Zeichen, um es zu verschieben, oder ziehe einen Operator aus der Zeile, um ihn zu entfernen.';

  @override
  String get helpScaleTitle => 'Die Waage';

  @override
  String get helpScale =>
      'Die Waage zeigt den Wert jeder Seite. Ist sie im Gleichgewicht, stimmt die Gleichung: Tippe auf Prüfen, um zu punkten.';

  @override
  String get helpRulesTitle => 'Regeln';

  @override
  String get helpRules =>
      'Ziffern dürfen nicht zusammengefügt werden (1 und 2 ergeben nicht 12) und alle müssen verwendet werden. Nur die Stufe Leicht erlaubt Divisionen mit nicht ganzzahligem Ergebnis.';

  @override
  String get helpOrderTitle => 'Rechenreihenfolge';

  @override
  String get helpOrder =>
      '* und / kommen vor + und −. √, ∛ und ein − vor einer Zahl gelten nur für die Zahl (oder Klammer) direkt danach: −3**2 = (−3)**2 = 9 und √9! = (√9)! = 6. ! gilt nur für die Zahl (oder Klammer) direkt davor: 2*3! = 2*(3!) = 12. Mit Klammern änderst du die Reihenfolge: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'Überspringen';

  @override
  String get helpSkip =>
      'Kennzeichen zu schwer? Tippe auf Überspringen, um eine mögliche Lösung zu sehen und ein anderes Kennzeichen zu bekommen. Gelöste Kennzeichen kommen nie wieder.';

  @override
  String get helpLevelsTitle => 'Stufen';

  @override
  String get helpKeyboardTitle => 'Tastatur';

  @override
  String get helpKeyboard =>
      'Am Computer tippst du die Operatoren: + - * (oder x) / ( ) ! ^ (Potenz) | (Betrag), r (√), c (∛), [ ] (Abrunden) und geschweifte Klammern (Aufrunden). Rücktaste löscht, die Pfeiltasten bewegen den Cursor und Enter prüft die Gleichung (und geht nach einer richtigen Antwort zum nächsten Kennzeichen).';

  @override
  String get opSqrt => 'Quadratwurzel';

  @override
  String get opCbrt => 'Kubikwurzel';

  @override
  String get opFact => 'Fakultät';

  @override
  String get opPow => 'Potenz';

  @override
  String get opAbs => 'Betrag';

  @override
  String get opFloor => 'Abrunden';

  @override
  String get opCeil => 'Aufrunden';

  @override
  String get modeLabel => 'Spielmodus';

  @override
  String get modeRandom => 'Zufall';

  @override
  String get modeSpecific => 'Gezielt';

  @override
  String get modeAdventure => 'Abenteuer';

  @override
  String get correctRepeated =>
      'Richtig! Du hattest dieses Kennzeichen schon gelöst, daher gibt es keine Punkte.';

  @override
  String get specificTitle => 'Kennzeichen wählen';

  @override
  String get specificPrompt =>
      'Gib die 4 Ziffern des Kennzeichens ein, das du lösen möchtest.';

  @override
  String get specificField => 'Ziffern des Kennzeichens';

  @override
  String get specificPlay => 'Spielen';

  @override
  String get specificInvalid => 'Gib genau 4 Ziffern ein.';

  @override
  String specificUnsolvable(String level) {
    return 'Dieses Kennzeichen hat auf der Stufe $level keine Lösung. Versuche eine andere Stufe oder ein anderes Kennzeichen.';
  }

  @override
  String get specificAlreadySolved =>
      'Du hast dieses Kennzeichen schon gelöst: Du kannst es noch einmal spielen, aber es gibt keine Punkte.';

  @override
  String get changePlate => 'Kennzeichen wechseln';

  @override
  String get moneyLabel => 'Münzen';

  @override
  String get adventureSolvedLabel => 'Kennzeichen';

  @override
  String get adventurePotLabel => 'Preis';

  @override
  String get adventureIntroTitle => 'Abenteuermodus';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'Du startest mit $money Münzen und nur + − × ÷ und Klammern. Jede richtige Antwort bringt Münzen, und je schneller du bist, desto größer der Preis. Ein falscher Versuch kostet $penalty und Überspringen kostet $skip. Kaufe fortgeschrittene Operatoren, um es leichter zu haben. Gehen dir die Münzen aus, ist das Abenteuer vorbei.';
  }

  @override
  String get adventureStart => 'Abenteuer starten';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rekord: $count Kennzeichen',
      one: 'Rekord: $count Kennzeichen',
      zero: 'Rekord: keine Kennzeichen',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: gesperrt, kostet $price Münzen';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return '$symbol kaufen?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'Kostet $price Münzen und bleibt bis zum Ende dieses Abenteuers freigeschaltet. Du hast $money.';
  }

  @override
  String get adventureBuy => 'Kaufen';

  @override
  String adventureCantAfford(int missing) {
    return 'Nicht genug Münzen: es fehlen $missing.';
  }

  @override
  String rewardMessage(int coins) {
    return 'Richtig! +$coins Münzen';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins Münzen';
  }

  @override
  String adventureSkip(int cost) {
    return 'Überspringen (−$cost)';
  }

  @override
  String get adventureGiveUp => 'Aufgeben';

  @override
  String get adventureGiveUpTitle => 'Abenteuer aufgeben?';

  @override
  String get adventureGiveUpBody =>
      'Das Abenteuer endet jetzt; die gelösten Kennzeichen zählen für deinen Rekord.';

  @override
  String get adventureOverTitle => 'Abenteuer vorbei';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du hast $count Kennzeichen gelöst.',
      one: 'Du hast $count Kennzeichen gelöst.',
      zero: 'Keine Kennzeichen gelöst.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'Neuer Rekord!';

  @override
  String get adventureRestart => 'Neues Abenteuer';

  @override
  String get statAdventureBest => 'Abenteuer-Rekord';

  @override
  String get helpModesTitle => 'Modi';

  @override
  String get helpModes =>
      'Zufall: Kennzeichen werden aus denen gezogen, die du noch nicht gelöst hast. Gezielt: Du gibst das Kennzeichen ein, das du lösen willst. Abenteuer: Starte mit Münzen und den Grundoperatoren, verdiene Münzen durch Lösen, verliere welche durch Fehler oder Überspringen und kaufe fortgeschrittene Operatoren; gehen die Münzen aus, ist das Spiel vorbei.';

  @override
  String get difficultyLabel => 'Schwierigkeit des Kennzeichens';

  @override
  String get difficultyShort => 'Kennzeichen';

  @override
  String get difficultyAny => 'Beliebig';

  @override
  String get difficultyEasy => 'Leicht';

  @override
  String get difficultyIntermediate => 'Mittel';

  @override
  String get difficultyHard => 'Schwer';

  @override
  String get difficultyVeryHard => 'Sehr schwer';

  @override
  String get difficultyHardest => 'Extrem';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: '+$bonus Bonus',
      zero: 'kein Bonus',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'Es gibt keine weiteren Kennzeichen der Schwierigkeit $difficulty mit Lösung auf der Stufe $level. Wähle eine andere Schwierigkeit oder Stufe.';
  }

  @override
  String get helpDifficultyTitle => 'Schwierigkeit des Kennzeichens';

  @override
  String get helpDifficulty =>
      'Neben der Stufe, die die erlaubten Operatoren festlegt, hat jedes Kennzeichen eine Schwierigkeit, je nachdem, wie schwer eine Lösung zu finden ist: leicht, mittel, schwer, sehr schwer oder extrem. Das Abzeichen neben dem Kennzeichen zeigt seine Schwierigkeit, und im Zufallsmodus kannst du die Schwierigkeit der gezogenen Kennzeichen wählen. Schwerere Kennzeichen bringen Extrapunkte: +1 mittel, +2 schwer, +3 sehr schwer und +5 extrem.';
}
