// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginTagline =>
      'Utilisez les quatre chiffres de la plaque pour former une égalité.';

  @override
  String get groupMembersTitle => 'Membres du groupe';

  @override
  String get languageLabel => 'Langue';

  @override
  String get navGame => 'Jeu';

  @override
  String get navProgress => 'Progression';

  @override
  String get navHelp => 'Aide';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get levelLabel => 'Niveau';

  @override
  String get levelEasy => 'Facile';

  @override
  String get levelIntermediate => 'Intermédiaire';

  @override
  String get levelAdvanced => 'Avancé';

  @override
  String get levelHard => 'Difficile';

  @override
  String levelPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points points par plaque',
      one: '$points point par plaque',
    );
    return '$_temp0';
  }

  @override
  String get plateCountry => 'BRÉSIL';

  @override
  String get leftSide => 'Côté gauche';

  @override
  String get rightSide => 'Côté droit';

  @override
  String get formulaLabel => 'Formule';

  @override
  String get operatorsLabel => 'Opérateurs';

  @override
  String get editHint =>
      'Touchez entre les pièces pour placer le curseur, puis touchez un opérateur pour l’insérer à cet endroit (ou faites glisser l’opérateur jusqu’à la ligne).';

  @override
  String get verify => 'Vérifier';

  @override
  String get skip => 'Passer';

  @override
  String get nextPlate => 'Plaque suivante';

  @override
  String get clear => 'Effacer tout';

  @override
  String get deleteOperator => 'Supprimer';

  @override
  String get moveLeft => 'Déplacer à gauche';

  @override
  String get moveRight => 'Déplacer à droite';

  @override
  String get removeOperator => 'Remettre dans le clavier';

  @override
  String get soundOn => 'Son activé';

  @override
  String get soundOff => 'Son désactivé';

  @override
  String correctMessage(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Bravo ! +$points points',
      one: 'Bravo ! +$points point',
    );
    return '$_temp0';
  }

  @override
  String notEqualMessage(String left, String right) {
    return 'Les côtés sont différents : $left ≠ $right';
  }

  @override
  String get saveError =>
      'Impossible d’enregistrer dans le cloud. Vérifiez votre connexion.';

  @override
  String get errEmptySide =>
      'Chaque côté du signe égal doit avoir au moins un chiffre.';

  @override
  String get errMissingOperator =>
      'Il manque un opérateur entre deux valeurs (on ne peut pas coller les chiffres).';

  @override
  String get errMissingOperand => 'Un opérateur n’a rien sur quoi agir.';

  @override
  String errUnbalanced(String symbol) {
    return 'Le symbole $symbol n’a pas son partenaire.';
  }

  @override
  String get errUnexpected => 'L’expression est incomplète.';

  @override
  String get errDivisionByZero => 'Division par zéro.';

  @override
  String get errNonIntegerDivision =>
      'À ce niveau, les divisions doivent donner un résultat entier.';

  @override
  String get errNegativeRoot =>
      'Un nombre négatif n’a pas de racine carrée réelle.';

  @override
  String get errInvalidFactorial =>
      'La factorielle n’existe que pour les entiers de 0 à 17.';

  @override
  String get errInvalidPower => 'Cette puissance n’a pas de résultat réel.';

  @override
  String get errOverflow => 'Le résultat est trop grand.';

  @override
  String errNotAllowed(String symbol) {
    return 'L’opérateur $symbol n’est pas autorisé à ce niveau.';
  }

  @override
  String get skipDialogTitle => 'Plaque passée';

  @override
  String get skipSolutionIntro => 'Une solution possible était :';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get close => 'Fermer';

  @override
  String get cancel => 'Annuler';

  @override
  String get loadingPlate => 'Tirage d’une plaque…';

  @override
  String get loadingData => 'Chargement…';

  @override
  String get loadError => 'Impossible de charger vos données depuis le cloud.';

  @override
  String get retry => 'Réessayer';

  @override
  String get allSolved => 'Vous avez résolu toutes les plaques de ce niveau !';

  @override
  String get scoreLabel => 'Points';

  @override
  String get solvedLabel => 'Résolues';

  @override
  String get skippedLabel => 'Passées';

  @override
  String get progressTitle => 'Progression';

  @override
  String get solvedPlatesTitle => 'Plaques résolues';

  @override
  String get noSolvedYet =>
      'Aucune plaque résolue pour l’instant. À vous de jouer !';

  @override
  String get rankingTitle => 'Classement';

  @override
  String get rankingEmpty => 'Pas encore de scores.';

  @override
  String get rankingYou => 'vous';

  @override
  String get anonymousPlayer => 'Joueur';

  @override
  String get refresh => 'Actualiser';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get appearanceSection => 'Apparence';

  @override
  String get themeMode => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get fontSize => 'Taille du texte';

  @override
  String get fontFamily => 'Police';

  @override
  String get fontPreview => 'Aperçu : (5 − 2)! = 6 × 1';

  @override
  String get seedColor => 'Couleur du thème';

  @override
  String get customColor => 'Couleur personnalisée';

  @override
  String get presetThemes => 'Thèmes prêts à l’emploi';

  @override
  String get presetOcean => 'Océan';

  @override
  String get presetForest => 'Forêt';

  @override
  String get presetSunset => 'Coucher de soleil';

  @override
  String get presetLavender => 'Lavande';

  @override
  String get presetGraphite => 'Graphite';

  @override
  String get soundSection => 'Son';

  @override
  String get soundEffects => 'Effets sonores';

  @override
  String get soundEffectsSubtitle => 'Désactivés par défaut';

  @override
  String get languageSection => 'Langue';

  @override
  String get accountSection => 'Compte';

  @override
  String signedInAs(String email) {
    return 'Connecté en tant que $email';
  }

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get manageAccount => 'Gérer le compte';

  @override
  String get chooseAvatar => 'Choisissez votre avatar';

  @override
  String avatarLabel(int number) {
    return 'Avatar $number';
  }

  @override
  String get avatarSaveFailed =>
      'Impossible d’enregistrer dans le cloud. L’avatar a été enregistré seulement sur cet appareil.';

  @override
  String get resetSettings => 'Rétablir les valeurs par défaut';

  @override
  String get helpTitle => 'Comment jouer';

  @override
  String get helpGoalTitle => 'Objectif';

  @override
  String get helpGoal =>
      'Chaque plaque a 4 chiffres. Sans changer leur ordre, insérez des opérateurs et placez le signe = pour former une égalité vraie. Exemple : avec 8131, √(8 + 1) = 3 ** 1.';

  @override
  String get helpHowTitle => 'Construire';

  @override
  String get helpHow =>
      'Touchez une pièce de la ligne pour placer le curseur (la barre colorée) du côté touché, puis touchez un opérateur du clavier pour l’insérer à cet endroit ; le curseur avance, vous pouvez donc en insérer plusieurs à la suite. ⌫ Supprimer enlève l’opérateur à gauche du curseur et Effacer tout les enlève tous. Vous pouvez aussi faire glisser : déposez un opérateur entre deux pièces, faites glisser le signe = pour le déplacer, ou faites sortir un opérateur de la ligne pour le retirer.';

  @override
  String get helpScaleTitle => 'La balance';

  @override
  String get helpScale =>
      'La balance montre la valeur de chaque côté. Quand elle est équilibrée, l’égalité est juste : touchez Vérifier pour marquer des points.';

  @override
  String get helpRulesTitle => 'Règles';

  @override
  String get helpRules =>
      'On ne peut pas coller les chiffres (1 et 2 ne font pas 12) et il faut tous les utiliser. Seul le niveau Facile accepte les divisions au résultat non entier.';

  @override
  String get helpOrderTitle => 'Ordre des opérations';

  @override
  String get helpOrder =>
      '* et / passent avant + et −. √, ∛ et un − devant un nombre ne s’appliquent qu’au nombre (ou aux parenthèses) juste après : −3**2 = (−3)**2 = 9 et √9! = (√9)! = 6. ! ne s’applique qu’au nombre (ou aux parenthèses) juste avant : 2*3! = 2*(3!) = 12. Utilisez des parenthèses pour changer l’ordre : −(3**2) = −9.';

  @override
  String get helpSkipTitle => 'Passer';

  @override
  String get helpSkip =>
      'Plaque trop difficile ? Touchez Passer pour voir une solution possible et recevoir une autre plaque. Les plaques déjà résolues ne reviennent jamais.';

  @override
  String get helpLevelsTitle => 'Niveaux';

  @override
  String get helpKeyboardTitle => 'Clavier';

  @override
  String get helpKeyboard =>
      'Sur un ordinateur, tapez les opérateurs : + - * (ou x) / ( ) ! ^ (puissance) | (valeur absolue), r (√), c (∛), [ ] (partie entière) et accolades (arrondi supérieur). Retour arrière efface, les flèches déplacent le curseur et Entrée vérifie l’équation (et passe à la plaque suivante après une bonne réponse).';

  @override
  String get opSqrt => 'racine carrée';

  @override
  String get opCbrt => 'racine cubique';

  @override
  String get opFact => 'factorielle';

  @override
  String get opPow => 'puissance';

  @override
  String get opAbs => 'valeur absolue';

  @override
  String get opFloor => 'partie entière';

  @override
  String get opCeil => 'arrondi supérieur';

  @override
  String get modeLabel => 'Mode de jeu';

  @override
  String get modeRandom => 'Aléatoire';

  @override
  String get modeSpecific => 'Au choix';

  @override
  String get modeAdventure => 'Aventure';

  @override
  String get correctRepeated =>
      'Bravo ! Vous aviez déjà résolu cette plaque, elle ne rapporte donc pas de points.';

  @override
  String get specificTitle => 'Choisir une plaque';

  @override
  String get specificPrompt =>
      'Tapez les 4 chiffres de la plaque que vous voulez résoudre.';

  @override
  String get specificField => 'Chiffres de la plaque';

  @override
  String get specificPlay => 'Jouer';

  @override
  String get specificInvalid => 'Tapez exactement 4 chiffres.';

  @override
  String specificUnsolvable(String level) {
    return 'Cette plaque n’a pas de solution au niveau $level. Essayez un autre niveau ou une autre plaque.';
  }

  @override
  String get specificAlreadySolved =>
      'Vous avez déjà résolu cette plaque : vous pouvez la rejouer, mais elle ne rapporte pas de points.';

  @override
  String get changePlate => 'Changer de plaque';

  @override
  String get moneyLabel => 'Pièces';

  @override
  String get adventureSolvedLabel => 'Plaques';

  @override
  String get adventurePotLabel => 'Prix';

  @override
  String get adventureIntroTitle => 'Mode aventure';

  @override
  String adventureIntro(int money, int penalty, int skip) {
    return 'Vous commencez avec $money pièces et seulement + − × ÷ et les parenthèses. Chaque bonne réponse rapporte des pièces, et plus vous êtes rapide, plus le prix est grand. Une vérification fausse coûte $penalty et passer coûte $skip. Achetez des opérateurs avancés pour vous faciliter la tâche. Si vous n’avez plus de pièces, l’aventure est terminée.';
  }

  @override
  String get adventureStart => 'Commencer l’aventure';

  @override
  String adventureBest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Record : $count plaques',
      one: 'Record : $count plaque',
      zero: 'Record : aucune plaque',
    );
    return '$_temp0';
  }

  @override
  String adventureLocked(String name, int price) {
    return '$name : verrouillé, coûte $price pièces';
  }

  @override
  String adventureBuyTitle(String symbol) {
    return 'Acheter $symbol ?';
  }

  @override
  String adventureBuyBody(int price, int money) {
    return 'Coûte $price pièces et reste débloqué jusqu’à la fin de cette aventure. Vous avez $money.';
  }

  @override
  String get adventureBuy => 'Acheter';

  @override
  String adventureCantAfford(int missing) {
    return 'Pas assez de pièces : il en manque $missing.';
  }

  @override
  String rewardMessage(int coins) {
    return 'Bravo ! +$coins pièces';
  }

  @override
  String penaltyNote(int coins) {
    return '−$coins pièces';
  }

  @override
  String adventureSkip(int cost) {
    return 'Passer (−$cost)';
  }

  @override
  String get adventureGiveUp => 'Abandonner';

  @override
  String get adventureGiveUpTitle => 'Abandonner l’aventure ?';

  @override
  String get adventureGiveUpBody =>
      'L’aventure se termine maintenant ; les plaques résolues comptent pour votre record.';

  @override
  String get adventureOverTitle => 'Aventure terminée';

  @override
  String adventureOverBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous avez résolu $count plaques.',
      one: 'Vous avez résolu $count plaque.',
      zero: 'Aucune plaque résolue.',
    );
    return '$_temp0';
  }

  @override
  String get adventureNewRecord => 'Nouveau record !';

  @override
  String get adventureRestart => 'Nouvelle aventure';

  @override
  String get statAdventureBest => 'Record en aventure';

  @override
  String get helpModesTitle => 'Modes';

  @override
  String get helpModes =>
      'Aléatoire : plaques tirées parmi celles que vous n’avez pas encore résolues. Au choix : vous tapez la plaque que vous voulez résoudre. Aventure : commencez avec des pièces et les opérateurs de base, gagnez des pièces en résolvant, perdez-en en vous trompant ou en passant, et achetez des opérateurs avancés ; sans pièces, la partie est finie.';

  @override
  String get difficultyLabel => 'Difficulté de la plaque';

  @override
  String get difficultyShort => 'Plaque';

  @override
  String get difficultyAny => 'Toutes';

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyIntermediate => 'Moyenne';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String get difficultyVeryHard => 'Très difficile';

  @override
  String get difficultyHardest => 'Extrême';

  @override
  String difficultyBonus(int bonus) {
    String _temp0 = intl.Intl.pluralLogic(
      bonus,
      locale: localeName,
      other: '+$bonus de bonus',
      zero: 'sans bonus',
    );
    return '$_temp0';
  }

  @override
  String difficultyExhausted(String difficulty, String level) {
    return 'Il n\'y a plus de plaques de difficulté $difficulty avec une solution au niveau $level. Choisissez une autre difficulté ou un autre niveau.';
  }

  @override
  String get helpDifficultyTitle => 'Difficulté de la plaque';

  @override
  String get helpDifficulty =>
      'En plus du niveau, qui définit les opérateurs autorisés, chaque plaque a une difficulté selon qu\'il est plus ou moins dur de trouver une solution : facile, moyenne, difficile, très difficile ou extrême. Le badge à côté de la plaque indique sa difficulté et, en mode aléatoire, vous pouvez choisir la difficulté des plaques tirées. Les plaques plus difficiles rapportent des points en plus : +1 moyenne, +2 difficile, +3 très difficile et +5 extrême.';
}
