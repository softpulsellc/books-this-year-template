// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Livres Cette Année';

  @override
  String get home => 'Accueil';

  @override
  String get library => 'Bibliothèque';

  @override
  String get stats => 'Statistiques';

  @override
  String get settings => 'Paramètres';

  @override
  String get booksThisYear => 'Livres Cette Année';

  @override
  String get booksFinished => 'Livres Terminés';

  @override
  String get yearlyGoal => 'Objectif de Lecture (Annuel)';

  @override
  String booksRemaining(int count) {
    return '$count livres restants';
  }

  @override
  String get goalReached => 'Objectif atteint! 🎉';

  @override
  String get quickAdd => 'Ajout Rapide';

  @override
  String get addBook => 'Ajouter un Livre';

  @override
  String get editBook => 'Modifier le Livre';

  @override
  String get bookTitle => 'Titre du Livre';

  @override
  String get author => 'Auteur';

  @override
  String get status => 'Statut';

  @override
  String get toRead => 'À Lire';

  @override
  String get reading => 'En Lecture';

  @override
  String get finished => 'Terminé';

  @override
  String get abandoned => 'Abandonné';

  @override
  String get startDate => 'Date de Début';

  @override
  String get finishDate => 'Date de Fin';

  @override
  String get tags => 'Étiquettes';

  @override
  String get tagsHint => 'Fiction, Science-Fiction, Classique';

  @override
  String get genre => 'Genre';

  @override
  String get selectGenre => 'Sélectionner un Genre';

  @override
  String get fiction => 'Fiction';

  @override
  String get nonFiction => 'Non-Fiction';

  @override
  String get mystery => 'Mystère';

  @override
  String get thriller => 'Thriller';

  @override
  String get romance => 'Romance';

  @override
  String get scienceFiction => 'Science-Fiction';

  @override
  String get fantasy => 'Fantastique';

  @override
  String get biography => 'Biographie';

  @override
  String get history => 'Histoire';

  @override
  String get selfHelp => 'Développement Personnel';

  @override
  String get business => 'Affaires';

  @override
  String get philosophy => 'Philosophie';

  @override
  String get poetry => 'Poésie';

  @override
  String get other => 'Autre';

  @override
  String get addBookImage => 'Ajouter une Image du Livre';

  @override
  String get takePhoto => 'Prendre une Photo';

  @override
  String get chooseFromGallery => 'Choisir dans la Galerie';

  @override
  String get removeImage => 'Supprimer l\'Image';

  @override
  String get currentlyReading => 'En Cours de Lecture';

  @override
  String get notes => 'Notes';

  @override
  String get addNote => 'Ajouter une Note';

  @override
  String get save => 'Enregistrer';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get search => 'Rechercher';

  @override
  String get filter => 'Filtrer';

  @override
  String get all => 'Tous';

  @override
  String get noBooks => 'Pas encore de livres';

  @override
  String get noBooksDescription =>
      'Commencez à suivre votre parcours de lecture';

  @override
  String get recentlyAdded => 'Récemment Ajoutés';

  @override
  String get toReadList => 'Liste de Lecture';

  @override
  String get favorites => 'Mes Favoris';

  @override
  String get totalFinished => 'Total Terminés';

  @override
  String get finishedThisMonth => 'Ce Mois-ci';

  @override
  String get topAuthor => 'Auteur Principal';

  @override
  String get averageTime => 'Temps Moyen';

  @override
  String days(int count) {
    return '$count jours';
  }

  @override
  String get advancedStats => 'Statistiques Avancées';

  @override
  String get monthlyBreakdown => 'Répartition Mensuelle';

  @override
  String get tagDistribution => 'Distribution des Étiquettes';

  @override
  String get genreDistribution => 'Distribution des Genres';

  @override
  String get last30Days => '30 Derniers Jours';

  @override
  String get premiumRequired => 'Premium Requis';

  @override
  String get premiumFeature =>
      'Cette fonctionnalité est réservée aux membres premium';

  @override
  String get unlockPremium => 'Débloquer avec Premium';

  @override
  String get getPremium => 'Obtenir Premium';

  @override
  String get yearlySubscription => 'Abonnement Annuel';

  @override
  String get lifetimePurchase => 'Achat à Vie';

  @override
  String get bestValue => 'Meilleure Valeur';

  @override
  String get restorePurchases => 'Restaurer les Achats';

  @override
  String get purchaseSuccess => 'Achat réussi!';

  @override
  String get purchaseFailed => 'Achat échoué';

  @override
  String get purchaseCancelled => 'Achat annulé';

  @override
  String get restoreSuccess => 'Sauvegarde restaurée';

  @override
  String get restoreFailed => 'Restauration échouée';

  @override
  String get export => 'Exporter';

  @override
  String get exportCSV => 'Exporter CSV';

  @override
  String get exportPDF => 'Exporter PDF';

  @override
  String get backup => 'Sauvegarde';

  @override
  String get restore => 'Restaurer';

  @override
  String get createBackup => 'Créer une Sauvegarde';

  @override
  String get restoreBackup => 'Restaurer la Sauvegarde';

  @override
  String get backupSuccess => 'Sauvegarde créée';

  @override
  String get theme => 'Thème';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get language => 'Langue';

  @override
  String get about => 'À Propos';

  @override
  String get privacy => 'Politique de Confidentialité';

  @override
  String get terms => 'Conditions d\'Utilisation';

  @override
  String get version => 'Version';

  @override
  String get setGoal => 'Définir un Objectif';

  @override
  String get editGoal => 'Modifier l\'Objectif';

  @override
  String get enterGoal => 'Entrez votre objectif annuel';

  @override
  String get confirmDelete => 'Supprimer ce livre?';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get required => 'Requis';

  @override
  String get optional => 'Optionnel';

  @override
  String get addFinishDate => 'Ajouter une date de fin?';

  @override
  String get addFinishDateDescription =>
      'Ce livre est marqué comme terminé mais n\'a pas de date de fin';

  @override
  String get searchBookOnline => 'Rechercher un Livre en Ligne';

  @override
  String get searchOnline => 'Rechercher en Ligne';

  @override
  String get manualEntry => 'Saisie Manuelle';

  @override
  String get scanBarcode => 'Scanner le Code-Barres';

  @override
  String get scanBarcodeHint => 'Scannez le code-barres au dos du livre';

  @override
  String get purchaseLog => 'Journal d\'Achat';

  @override
  String get lendingInfo => 'Informations de Prêt';

  @override
  String get purchaseDate => 'Date d\'Achat';

  @override
  String get platform => 'Plateforme';

  @override
  String get price => 'Prix';

  @override
  String get borrowedDate => 'Date d\'Emprunt';

  @override
  String get dueDate => 'Date d\'Échéance';

  @override
  String get lender => 'Prêteur';

  @override
  String get notesOptional => 'Notes (Optionnel)';

  @override
  String get isbn => 'ISBN';

  @override
  String get pageCount => 'Nombre de Pages';

  @override
  String get publishedDate => 'Date de Publication';

  @override
  String get description => 'Description';

  @override
  String get publisher => 'Éditeur';

  @override
  String get addToFavorites => 'Ajouter aux Favoris';

  @override
  String get removeFromFavorites => 'Retirer des Favoris';

  @override
  String get noFavorites => 'Pas encore de livres favoris';

  @override
  String get camera => 'Caméra';

  @override
  String get gallery => 'Galerie';

  @override
  String get selectDate => 'Sélectionner une Date';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get autoDateEnabled => 'Date automatique définie';

  @override
  String get currentPage => 'Page Actuelle';

  @override
  String get readingProgress => 'Progression de Lecture';

  @override
  String get daysReading => 'Jours de lecture';

  @override
  String get addPhoto => 'Ajouter une Photo';

  @override
  String get takePhotoNote => 'Prendre une Photo pour la Note';

  @override
  String get choosePhotoNote => 'Choisir une Photo pour la Note';

  @override
  String get noResultsFound => 'Aucun livre trouvé';

  @override
  String get pages => 'pages';

  @override
  String get onboarding1Title => 'Suivez Votre Parcours de Lecture';

  @override
  String get onboarding1Description =>
      'Gardez une trace de tous les livres que vous lisez tout au long de l\'année. Fixez des objectifs et surveillez vos progrès.';

  @override
  String get onboarding2Title => 'Organisez Votre Bibliothèque';

  @override
  String get onboarding2Description =>
      'Catégorisez les livres par statut, ajoutez des étiquettes et créez votre liste de lecture personnelle.';

  @override
  String get onboarding3Title => 'Prenez des Notes et Suivez les Progrès';

  @override
  String get onboarding3Description =>
      'Ajoutez des notes avec des photos, suivez votre progression de lecture et consultez des statistiques détaillées.';

  @override
  String get onboarding4Title => 'Débloquez les Fonctionnalités Premium';

  @override
  String get onboarding4Description =>
      'Accédez aux statistiques avancées, aux livres illimités et exportez vos données de lecture.';

  @override
  String get getStarted => 'Commencer';

  @override
  String get next => 'Suivant';

  @override
  String get skip => 'Passer';

  @override
  String get bookDetails => 'Détails du Livre';

  @override
  String get searchMillionsOfBooks =>
      'Recherchez des millions de livres en ligne';

  @override
  String get unknownAuthor => 'Auteur Inconnu';

  @override
  String get editPurchaseInfo => 'Modifier les Informations d\'Achat';

  @override
  String get editLendingInfo => 'Modifier les Informations de Prêt';

  @override
  String get photoNote => 'Note photo';

  @override
  String get tapHeartToAddFavorites =>
      'Appuyez sur l\'icône cœur sur n\'importe quel livre pour l\'ajouter aux favoris';

  @override
  String get textNote => 'Note texte';

  @override
  String get noToReadBooks =>
      'Pas encore de livres dans votre liste de lecture';

  @override
  String get howToAddBook => 'Comment souhaitez-vous ajouter un livre?';

  @override
  String get searchOnlineDescription =>
      'Recherchez des millions de livres en ligne';

  @override
  String get manualEntryDescription =>
      'Entrez les détails du livre manuellement';

  @override
  String get bookAddedSuccessfully => 'Livre ajouté avec succès!';

  @override
  String get bookStatusUpdated => 'Book status updated!';

  @override
  String get bookAlreadyExists => 'Book Already Exists';

  @override
  String bookAlreadyExistsMessage(
      String title, String currentStatus, String newStatus) {
    return '\"$title\" is already in your library as \"$currentStatus\". Would you like to change it to \"$newStatus\"?';
  }

  @override
  String get changeStatus => 'Change Status';

  @override
  String get markAsRead => 'Marquer comme Lu';

  @override
  String get selectFinishDate => 'Sélectionner la Date de Fin';

  @override
  String get updatePage => 'Mettre à Jour la Page';

  @override
  String get pageProgress => 'Progression de Page';

  @override
  String get readingGoal => 'Objectif de Lecture';

  @override
  String get appearance => 'Apparence';

  @override
  String get data => 'Données';

  @override
  String get aboutApp => 'À Propos';

  @override
  String get upgradeToPremium => 'Passer à Premium';

  @override
  String get unlockAllFeatures => 'Débloquer toutes les fonctionnalités';

  @override
  String get exportData => 'Exporter les Données';

  @override
  String get exportDataSubtitle => 'Exporter en CSV ou PDF';

  @override
  String get backupData => 'Sauvegarde';

  @override
  String get backupDataSubtitle => 'Sauvegarder vos données';

  @override
  String get rateApp => 'Noter l\'App';

  @override
  String get shareWithFriends => 'Partager avec des Amis';

  @override
  String get feedback => 'Commentaires';

  @override
  String get couldNotOpenStore => 'Impossible d\'ouvrir le magasin';

  @override
  String get couldNotOpenEmail => 'Impossible d\'ouvrir l\'app email';

  @override
  String get csvCreated => 'Fichier CSV créé';

  @override
  String get pdfCreated => 'Fichier PDF créé';

  @override
  String get exportError => 'Erreur d\'exportation';

  @override
  String get pdfError => 'Erreur de création PDF';

  @override
  String get settingsLoadError => 'Impossible de charger les paramètres';

  @override
  String get excelCompatible => 'Compatible Excel';

  @override
  String get printableReport => 'Rapport imprimable';

  @override
  String get books => 'livres';

  @override
  String get inYourFavorites => 'dans vos favoris';

  @override
  String get goodMorning => 'Bonjour';

  @override
  String get goodAfternoon => 'Bon après-midi';

  @override
  String get goodEvening => 'Bonsoir';

  @override
  String get updatePageTitle => 'Mettre à Jour la Page';

  @override
  String get coverPhoto => 'Photo de Couverture';

  @override
  String get removeCover => 'Supprimer la Couverture';

  @override
  String get completed => 'terminé';

  @override
  String get seeAll => 'Voir Tout';

  @override
  String get dailyStreak => 'Série Quotidienne';

  @override
  String get mon => 'Lun';

  @override
  String get tue => 'Mar';

  @override
  String get wed => 'Mer';

  @override
  String get thu => 'Jeu';

  @override
  String get fri => 'Ven';

  @override
  String get sat => 'Sam';

  @override
  String get sun => 'Dim';

  @override
  String streakDays(int count) {
    return 'Série de $count jours';
  }

  @override
  String get keepItUp => 'Continuez comme ça!';

  @override
  String get startReading => 'Commencez à lire aujourd\'hui!';

  @override
  String get expandYourLibrary => 'Agrandissez votre bibliothèque';

  @override
  String get tips => 'Conseils';

  @override
  String get tipSearchOnline =>
      'Recherchez en ligne pour trouver des livres avec couvertures et détails automatiquement';

  @override
  String get tipBarcode =>
      'Scannez le code-barres du livre pour une saisie rapide';

  @override
  String get tipManual =>
      'Utilisez la saisie manuelle pour les livres non trouvés en ligne';

  @override
  String get notifications => 'Notifications';

  @override
  String get noNotifications => 'Aucune notification';

  @override
  String get noNotificationsDescription =>
      'Vous êtes à jour! Revenez plus tard pour les mises à jour.';

  @override
  String get showMore => 'Afficher plus';

  @override
  String get showLess => 'Afficher moins';

  @override
  String get noAds => 'Sans Publicité';

  @override
  String get noAdsDesc => 'Profitez de la lecture sans interruptions';

  @override
  String get unlimitedBooks => 'Livres Illimités';

  @override
  String get unlimitedBooksDesc => 'Ajoutez autant de livres que vous voulez';

  @override
  String get advancedStatsDesc => 'Analyses détaillées et graphiques';

  @override
  String get cloudBackup => 'Sauvegarde Cloud';

  @override
  String get cloudBackupDesc =>
      'Gardez vos données en sécurité et synchronisées';

  @override
  String get pdfExport => 'Export PDF';

  @override
  String get pdfExportDesc => 'Exportez votre liste de livres en PDF';

  @override
  String get customThemes => 'Thèmes Personnalisés';

  @override
  String get customThemesDesc => 'Personnalisez votre expérience de lecture';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get yearly => 'Yearly';

  @override
  String get year => 'an';

  @override
  String get subscribe => 'S\'abonner Maintenant';

  @override
  String get cancelAnytime => 'Annulez à tout moment';

  @override
  String get noPurchasesToRestore => 'Aucun achat à restaurer';

  @override
  String get welcomeToPremium =>
      'Bienvenue dans Premium! Profitez de toutes les fonctionnalités.';

  @override
  String get continueText => 'Continuer';

  @override
  String get close => 'Fermer';

  @override
  String get yearlyPrice => '15,99\$/an';

  @override
  String get onboardingPremiumTitle => 'Libérez Tout Votre Potentiel';

  @override
  String get onboardingPremiumSubtitle =>
      'Tirez le meilleur parti de votre parcours de lecture';

  @override
  String get maybeLater => 'Peut-être Plus Tard';

  @override
  String get sortBy => 'Trier par';

  @override
  String get recentlyAddedSort => 'Ajouté récemment';

  @override
  String get bookTitleSort => 'Titre du livre';

  @override
  String get authorNameSort => 'Nom de l\'auteur';

  @override
  String booksCount(int count) {
    return '$count livres';
  }

  @override
  String get congratsGoalReached =>
      ' Félicitations! Vous avez atteint votre objectif!';

  @override
  String get readingStreak => 'Série de Lecture';

  @override
  String get currentStreak => 'Série Actuelle';

  @override
  String get longestStreak => 'Plus Longue Série';

  @override
  String get thisWeek => 'Cette Semaine';

  @override
  String get monthlyReading => 'Lecture Mensuelle';

  @override
  String get detailedStats => 'Statistiques Détaillées';

  @override
  String get totalBooks => 'Total des Livres';

  @override
  String get totalPages => 'Total des Pages';

  @override
  String get avgPagesPerBook => 'Pages Moy./Livre';

  @override
  String get avgDaysPerBook => 'Jours Moy./Livre';

  @override
  String get mostReadGenre => 'Genre le Plus Lu';

  @override
  String get mostReadAuthor => 'Auteur le Plus Lu';

  @override
  String get completionRate => 'Taux d\'Achèvement';

  @override
  String get pagesRead => 'Pages Lues';

  @override
  String percentCompleted(int percent) {
    return '$percent% terminé';
  }

  @override
  String get removeCoverPhoto => 'Supprimer la Couverture';

  @override
  String get notificationTitle => 'Notification';

  @override
  String get markAsReadNotification => 'Marquer comme lu';

  @override
  String get deleteNotification => 'Supprimer';

  @override
  String get colorTheme => 'Thème de Couleur';

  @override
  String lastBackup(String date) {
    return 'Dernière sauvegarde: $date';
  }

  @override
  String get noBackupYet => 'Pas encore de sauvegarde';

  @override
  String get backupNow => 'Sauvegarder';

  @override
  String get backupSubtitle => 'Sauvegardez vos livres dans le cloud';

  @override
  String get restoreNow => 'Restaurer';

  @override
  String get restoreSubtitle => 'Restaurer la sauvegarde du cloud';

  @override
  String booksBackedUp(int count) {
    return '$count livres sauvegardés avec succès';
  }

  @override
  String get backupFailed => 'Sauvegarde échouée';

  @override
  String get restoreConfirmTitle => 'Restaurer la Sauvegarde';

  @override
  String get restoreConfirmMessage =>
      'La sauvegarde du cloud sera restaurée. Vos livres existants seront conservés, les livres de la sauvegarde seront ajoutés. Voulez-vous continuer?';

  @override
  String booksRestored(int count) {
    return '$count livres restaurés avec succès';
  }

  @override
  String get shareAppMessage =>
      'Essayez l\'app Livres Cette Année! Suivez vos objectifs de lecture et gérez votre collection. 📚\n\nhttps://play.google.com/store/apps/details?id=com.example.booksthisyear';

  @override
  String get shareAppSubject => 'Livres Cette Année';

  @override
  String get feedbackEmailSubject => 'Livres Cette Année - Commentaires';

  @override
  String get feedbackEmailBody => 'Bonjour,\n\n';

  @override
  String get statsLoading => 'Chargement des statistiques...';

  @override
  String get statsError => 'Impossible de charger les statistiques';

  @override
  String get startReadingToday =>
      'Commencez à lire aujourd\'hui et créez une série!';

  @override
  String get booksLabel => 'Livres';

  @override
  String get addFavoritesHint =>
      'Ajoutez vos livres préférés aux favoris\net accédez-y facilement';

  @override
  String get tapHeartHint => 'Appuyez sur l\'icône cœur sur une carte';

  @override
  String get noCurrentlyReading => 'Vous ne lisez aucun livre en ce moment';

  @override
  String get selectBookToRead => 'Sélectionnez un livre et commencez à lire';

  @override
  String get selectBook => 'Sélectionner un Livre →';

  @override
  String get tryDifferentKeywords =>
      'Essayez différents mots-clés\nou ajoutez un nouveau livre';

  @override
  String booksPerMonthGreat(String count) {
    return 'Vous lisez $count livres par mois - excellent rythme!';
  }

  @override
  String booksPerMonthSteady(String count) {
    return 'Vous lisez $count livres par mois - progrès constant.';
  }

  @override
  String totalBooksRead(int count) {
    return 'Vous avez lu $count livres cette année. Chaque livre compte!';
  }

  @override
  String pagesReadInsight(int pages, int books) {
    return 'Vous avez lu $pages pages - c\'est $books livres moyens!';
  }

  @override
  String pagesPerDayBookworm(int count) {
    return '$count pages par jour - rat de bibliothèque!';
  }

  @override
  String pagesPerDayAverage(int count) {
    return 'Vous lisez en moyenne $count pages par jour.';
  }

  @override
  String get addBooksForStats =>
      'Ajoutez des livres pour créer vos statistiques personnelles!';

  @override
  String get everyBookIsAStep => 'Chaque livre est un pas. Continuez!';

  @override
  String get addGenreHint =>
      'Ajoutez des genres à vos livres\npour enrichir vos statistiques';

  @override
  String get halfwayThere => '📚 Vous avez passé la moitié! Continuez!';

  @override
  String get everyBookNewWorld =>
      '✨ Chaque livre est un nouveau monde. Continuez à lire!';

  @override
  String get firstStepImportant =>
      '📖 Le premier pas est le plus important. Commencez!';

  @override
  String goalBooksCount(int count) {
    return ' / $count livres';
  }

  @override
  String tooltipBooks(int count) {
    return '$count livres';
  }

  @override
  String daysCount(int count) {
    return '$count jours';
  }

  @override
  String get readingStreakLabel => 'Série de lecture';

  @override
  String get streakDaysLabel => 'Jours Série';

  @override
  String streakDaysFire(int count) {
    return '$count jours de série! 🔥';
  }

  @override
  String keepStreakAlive(int count) {
    return 'Gardez votre série de $count jours!';
  }

  @override
  String get didntReadToday =>
      'Vous n\'avez pas lu aujourd\'hui, ne perdez pas votre série!';

  @override
  String greatStreak(int count) {
    return '🔥 $count jours de série! Vous êtes incroyable!';
  }

  @override
  String get goalCompleted =>
      '🎉 Vous avez atteint votre objectif annuel! En définir un nouveau?';

  @override
  String get monthJan => 'J';

  @override
  String get monthFeb => 'F';

  @override
  String get monthMar => 'M';

  @override
  String get monthApr => 'A';

  @override
  String get monthMay => 'M';

  @override
  String get monthJun => 'J';

  @override
  String get monthJul => 'J';

  @override
  String get monthAug => 'A';

  @override
  String get monthSep => 'S';

  @override
  String get monthOct => 'O';

  @override
  String get monthNov => 'N';

  @override
  String get monthDec => 'D';

  @override
  String get dayMon => 'L';

  @override
  String get dayTue => 'M';

  @override
  String get dayWed => 'M';

  @override
  String get dayThu => 'J';

  @override
  String get dayFri => 'V';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'D';

  @override
  String get viewOnboarding => 'Voir le Tutoriel';

  @override
  String get tutorial => 'Tutoriel';

  @override
  String get onboardingWelcomeTitle => 'Votre Voyage de Lecture\nCommence Ici';

  @override
  String get onboardingWelcomeSubtitle =>
      'Suivez les livres que vous lisez,\nprenez des notes et atteignez vos objectifs';

  @override
  String get onboardingTrackTitle => 'Suivez Tout';

  @override
  String get onboardingTrackFeature1 => 'Livres lus et à lire';

  @override
  String get onboardingTrackFeature2 => 'Notes et citations';

  @override
  String get onboardingTrackFeature3 => 'Statistiques détaillées';

  @override
  String get onboardingTrackFeature4 => 'Série de lecture quotidienne';

  @override
  String get onboardingGoalTitle => 'Définissez Votre Objectif Annuel';

  @override
  String get onboardingGoalSubtitle =>
      'Combien de livres voulez-vous lire cette année?';

  @override
  String get goalPerMonth1 => '1 par mois';

  @override
  String get goalPerMonth2 => '2 par mois';

  @override
  String get goalPerMonth3 => '3 par mois';

  @override
  String get goalPerWeek1 => '1 par semaine';

  @override
  String get encouragement12 => 'Excellent début! La régularité est clé.';

  @override
  String get encouragement24 => 'Bel objectif! Un demi-livre par semaine.';

  @override
  String get encouragement36 => 'Ambitieux! Un livre tous les 10 jours.';

  @override
  String get encouragement52 => 'Rat de bibliothèque! Un livre par semaine.';

  @override
  String get continueReading => 'Continuer à Lire';

  @override
  String continueReadingMessage(String title) {
    return 'N\'oubliez pas de continuer à lire \"$title\"!';
  }

  @override
  String get congratulations => 'Félicitations! 🎉';

  @override
  String booksFinishedThisYear(int count) {
    return 'Vous avez terminé $count livres cette année!';
  }

  @override
  String get readingSuggestion => 'Suggestion de Lecture';

  @override
  String booksWaitingInList(int count) {
    return '$count livres attendent dans votre liste. Pourquoi ne pas en commencer un nouveau?';
  }

  @override
  String minutesAgo(int count) {
    return 'il y a $count minutes';
  }

  @override
  String hoursAgo(int count) {
    return 'il y a $count heures';
  }

  @override
  String daysAgo(int count) {
    return 'il y a $count jours';
  }
}
