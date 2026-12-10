// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'Usa le quattro cifre della targa per costruire un’uguaglianza.';

  @override
  String get groupMembersTitle => 'Membri del gruppo';

  @override
  String get languageLabel => 'Lingua';

  @override
  String get navGame => 'Gioco';

  @override
  String get navProgress => 'Progressi';

  @override
  String get navHelp => 'Aiuto';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get levelLabel => 'Livello';

  @override
  String get levelEasy => 'Facile';

  @override
  String get levelIntermediate => 'Intermedio';

  @override
  String get levelAdvanced => 'Avanzato';

  @override
  String get levelHard => 'Difficile';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points punti per targa',
      one: '$points punto per targa',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'BRASILE';

  @override
  String get leftSide => 'Lato sinistro';

  @override
  String get rightSide => 'Lato destro';

  @override
  String get formulaLabel => 'Formula';

  @override
  String get operatorsLabel => 'Operatori';

  @override
  String get editHint =>
      'Tocca tra i pezzi per posizionare il cursore, poi tocca un operatore per inserirlo lì (oppure trascina l’operatore sulla riga).';

  @override
  String get verify => 'Verifica';

  @override
  String get skip => 'Salta';

  @override
  String get nextPlate => 'Targa successiva';

  @override
  String get clear => 'Svuota';

  @override
  String get deleteOperator => 'Cancella';

  @override
  String get moveLeft => 'Sposta a sinistra';

  @override
  String get moveRight => 'Sposta a destra';

  @override
  String get removeOperator => 'Rimetti nella tastiera';

  @override
  String get soundOn => 'Audio attivo';

  @override
  String get soundOff => 'Audio disattivato';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Esatto! +$points punti',
      one: 'Esatto! +$points punto',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'I lati sono diversi: $left ≠ $right';
  }

  @override
  String get saveError =>
      'Impossibile salvare nel cloud. Controlla la connessione.';

  @override
  String get errEmptySide =>
      'Ogni lato del segno di uguale deve avere almeno una cifra.';

  @override
  String get errMissingOperator =>
      'Manca un operatore tra due valori (le cifre non si possono unire).';

  @override
  String get errMissingOperand => 'C’è un operatore senza nulla su cui agire.';

  @override
  String errUnbalanced(String symbol) {
    return 'Al simbolo $symbol manca la sua coppia.';
  }

  @override
  String get errUnexpected => 'L’espressione è incompleta.';

  @override
  String get errDivisionByZero => 'Divisione per zero.';

  @override
  String get errNonIntegerDivision =>
      'A questo livello le divisioni devono avere un risultato intero.';

  @override
  String get errNegativeRoot =>
      'Un numero negativo non ha radice quadrata reale.';

  @override
  String get errInvalidFactorial =>
      'Il fattoriale vale solo per gli interi da 0 a 17.';

  @override
  String get errInvalidPower => 'Questa potenza non ha un risultato reale.';

  @override
  String get errOverflow => 'Il risultato è troppo grande.';

  @override
  String errNotAllowed(String symbol) {
    return 'L’operatore $symbol non è consentito a questo livello.';
  }

  @override
  String get skipDialogTitle => 'Targa saltata';

  @override
  String get skipSolutionIntro => 'Una possibile soluzione era:';

  @override
  String get continueLabel => 'Continua';

  @override
  String get close => 'Chiudi';

  @override
  String get cancel => 'Annulla';

  @override
  String get loadingPlate => 'Estrazione della targa…';

  @override
  String get loadingData => 'Caricamento…';

  @override
  String get loadError => 'Impossibile caricare i tuoi dati dal cloud.';

  @override
  String get retry => 'Riprova';

  @override
  String get allSolved => 'Hai risolto tutte le targhe di questo livello!';

  @override
  String get scoreLabel => 'Punti';

  @override
  String get solvedLabel => 'Risolte';

  @override
  String get skippedLabel => 'Saltate';

  @override
  String get progressTitle => 'Progressi';

  @override
  String get solvedPlatesTitle => 'Targhe risolte';

  @override
  String get noSolvedYet => 'Nessuna targa risolta finora. Vai a giocare!';

  @override
  String get rankingTitle => 'Classifica';

  @override
  String get rankingEmpty => 'Ancora nessun punteggio.';

  @override
  String get rankingYou => 'tu';

  @override
  String get anonymousPlayer => 'Giocatore';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get appearanceSection => 'Aspetto';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get fontSize => 'Dimensione del testo';

  @override
  String get fontFamily => 'Carattere';

  @override
  String get fontPreview => 'Anteprima: (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'Colore del tema';

  @override
  String get customColor => 'Colore personalizzato';

  @override
  String get presetThemes => 'Temi pronti';

  @override
  String get presetOcean => 'Oceano';

  @override
  String get presetForest => 'Foresta';

  @override
  String get presetSunset => 'Tramonto';

  @override
  String get presetLavender => 'Lavanda';

  @override
  String get presetGraphite => 'Grafite';

  @override
  String get soundSection => 'Audio';

  @override
  String get soundEffects => 'Effetti sonori';

  @override
  String get soundEffectsSubtitle => 'Disattivati di default';

  @override
  String get languageSection => 'Lingua';

  @override
  String get accountSection => 'Account';

  @override
  String signedInAs(String email) {
    return 'Accesso come $email';
  }

  @override
  String get signOut => 'Esci';

  @override
  String get manageAccount => 'Gestisci account';

  @override
  String get chooseAvatar => 'Scegli il tuo avatar';

  @override
  String avatarLabel(int number) {
    return 'Avatar $number';
  }

  @override
  String get avatarSaveFailed =>
      'Impossibile salvare nel cloud. L’avatar è stato salvato solo su questo dispositivo.';

  @override
  String get resetSettings => 'Ripristina predefiniti';

  @override
  String get helpTitle => 'Come si gioca';

  @override
  String get helpGoalTitle => 'Obiettivo';

  @override
  String get helpGoal =>
      'Ogni targa ha 4 cifre. Senza cambiarne l’ordine, inserisci operatori e posiziona il segno = per costruire un’uguaglianza vera. Esempio: con 8131, √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'Costruire';

  @override
  String get helpHow =>
      'Tocca un pezzo della riga per mettere il cursore (la barra colorata) dal lato toccato, poi tocca un operatore della tastiera per inserirlo lì; il cursore avanza, quindi puoi inserirne diversi di seguito. ⌫ Cancella toglie l’operatore a sinistra del cursore e Svuota li toglie tutti. Puoi anche trascinare: lascia un operatore tra due pezzi, trascina il segno = per spostarlo, o trascina un operatore fuori dalla riga per toglierlo.';

  @override
  String get helpScaleTitle => 'La bilancia';

  @override
  String get helpScale =>
      'La bilancia mostra il valore di ogni lato. Quando è in equilibrio l’uguaglianza è giusta: tocca Verifica per fare punti.';

  @override
  String get helpRulesTitle => 'Regole';

  @override
  String get helpRules =>
      'Le cifre non si possono unire (1 e 2 non fanno 12) e vanno usate tutte. Solo il livello Facile accetta divisioni con risultato non intero.';

  @override
  String get helpOrderTitle => 'Ordine delle operazioni';

  @override
  String get helpOrder =>
      '* e / vengono prima di + e −. √, ∛ e un − davanti a un numero valgono solo per il numero (o la parentesi) subito dopo: −3**2 = (−3)**2 = 9 e √9! = (√9)! = 6. ! vale solo per il numero (o la parentesi) subito prima: 2*3! = 2*(3!) = 12. Usa le parentesi per cambiare l’ordine: −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'Saltare';

  @override
  String get helpSkip =>
      'Targa troppo difficile? Tocca Salta per vedere una possibile soluzione e ricevere un’altra targa. Le targhe già risolte non tornano mai.';

  @override
  String get helpLevelsTitle => 'Livelli';

  @override
  String get helpKeyboardTitle => 'Tastiera';

  @override
  String get helpKeyboard =>
      'Al computer, digita gli operatori: + - * (o x) / ( ) ! ^ (potenza) | (valore assoluto), r (√), c (∛), [ ] (parte intera) e parentesi graffe (arrotondamento per eccesso). Backspace cancella, le frecce muovono il cursore e Invio verifica l’equazione (e passa alla targa successiva dopo una risposta giusta).';

  @override
  String get opSqrt => 'radice quadrata';

  @override
  String get opCbrt => 'radice cubica';

  @override
  String get opFact => 'fattoriale';

  @override
  String get opPow => 'potenza';

  @override
  String get opAbs => 'valore assoluto';

  @override
  String get opFloor => 'parte intera';

  @override
  String get opCeil => 'arrotondamento per eccesso';

  @override
  String get modeLabel => 'Modalità di gioco';

  @override
  String get modeRandom => 'Casuale';

  @override
  String get modeSpecific => 'A scelta';

  @override
  String get modeAdventure => 'Avventura';

  @override
  String get correctRepeated =>
      'Esatto! Avevi già risolto questa targa, quindi non vale punti.';

  @override
  String get specificTitle => 'Scegli una targa';

  @override
  String get specificPrompt =>
      'Digita le 4 cifre della targa che vuoi risolvere.';

  @override
  String get specificField => 'Cifre della targa';

  @override
  String get specificPlay => 'Gioca';

  @override
  String get specificInvalid => 'Digita esattamente 4 cifre.';

  @override
  String specificUnsolvable(String level) {
    return 'Questa targa non ha soluzione al livello $level. Prova un altro livello o un’altra targa.';
  }

  @override
  String get specificAlreadySolved =>
      'Hai già risolto questa targa: puoi rigiocarla, ma non vale punti.';

  @override
  String get changePlate => 'Cambia targa';

  @override
  String get moneyLabel => 'Monete';

  @override
  String get adventureSolvedLabel => 'Targhe';

  @override
  String get adventurePotLabel => 'Premio';

  @override
  String get adventureIntroTitle => 'Modalità avventura';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'Inizi con $money monete e solo + − × ÷ e le parentesi. Ogni risposta giusta fa guadagnare monete, e più sei veloce, più grande è il premio. Una verifica sbagliata costa $penalty e saltare costa $skip. Compra operatori avanzati per renderti la vita più facile. Se finisci le monete, l’avventura è finita.';
  }

  @override
  String get adventureStart => 'Inizia l’avventura';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Record: $count targhe',
      one: 'Record: $count targa',
      zero: 'Record: nessuna targa',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name: bloccato, costa $price monete';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return 'Comprare $symbol?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'Costa $price monete e resta sbloccato fino alla fine di questa avventura. Hai $money.';
  }

  @override
  String get adventureBuy => 'Compra';

  @override
  String adventureCantAfford(int missing) {
    return 'Monete insufficienti: ne mancano $missing.';
  }

  @override
  String rewardMessage(int coins) {
    return 'Esatto! +$coins monete';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins monete';
  }

  @override
  String adventureSkip(int cost) {
    return 'Salta (−$cost)';
  }

  @override
  String get adventureGiveUp => 'Arrenditi';

  @override
  String get adventureGiveUpTitle => 'Abbandonare l’avventura?';

  @override
  String get adventureGiveUpBody =>
      'L’avventura finisce ora; le targhe risolte contano per il tuo record.';

  @override
  String get adventureOverTitle => 'Avventura finita';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hai risolto $count targhe.',
      one: 'Hai risolto $count targa.',
      zero: 'Nessuna targa risolta.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'Nuovo record!';

  @override
  String get adventureRestart => 'Nuova avventura';

  @override
  String get statAdventureBest => 'Record in avventura';

  @override
  String get helpModesTitle => 'Modalità';

  @override
  String get helpModes =>
      'Casuale: targhe estratte tra quelle che non hai ancora risolto. A scelta: digiti la targa che vuoi risolvere. Avventura: inizia con monete e gli operatori di base, guadagna monete risolvendo, perdine sbagliando o saltando e compra operatori avanzati; se finisci le monete, la partita è finita.';

  @override
  String get difficultyLabel => 'Difficoltà della targa';

  @override
  String get difficultyShort => 'Targa';

  @override
  String get difficultyAny => 'Qualsiasi';

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyIntermediate => 'Media';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String get difficultyVeryHard => 'Molto difficile';

  @override
  String get difficultyHardest => 'Estrema';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: '+$bonus di bonus',
      zero: 'nessun bonus',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'Non ci sono altre targhe di difficoltà $difficulty con soluzione al livello $level. Scegli un’altra difficoltà o un altro livello.';
  }

  @override
  String get helpDifficultyTitle => 'Difficoltà della targa';

  @override
  String get helpDifficulty =>
      'Oltre al livello, che stabilisce gli operatori consentiti, ogni targa ha una difficoltà in base a quanto è difficile trovare una soluzione: facile, media, difficile, molto difficile o estrema. Il badge accanto alla targa ne mostra la difficoltà e, nella modalità casuale, puoi scegliere la difficoltà delle targhe estratte. Le targhe più difficili valgono punti extra: +1 media, +2 difficile, +3 molto difficile e +5 estrema.';
}
