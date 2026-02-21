// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Books This Year';

  @override
  String get home => 'Home';

  @override
  String get library => 'Library';

  @override
  String get stats => 'Stats';

  @override
  String get settings => 'Settings';

  @override
  String get booksThisYear => 'Books This Year';

  @override
  String get booksFinished => 'Books Finished';

  @override
  String get yearlyGoal => 'Reading Goal (Yearly)';

  @override
  String booksRemaining(int count) {
    return '$count books remaining';
  }

  @override
  String get goalReached => 'Goal reached! 🎉';

  @override
  String get quickAdd => 'Quick Add';

  @override
  String get addBook => 'Add Book';

  @override
  String get editBook => 'Edit Book';

  @override
  String get bookTitle => 'Book Title';

  @override
  String get author => 'Author';

  @override
  String get status => 'Status';

  @override
  String get toRead => 'To Read';

  @override
  String get reading => 'Reading';

  @override
  String get finished => 'Finished';

  @override
  String get abandoned => 'Abandoned';

  @override
  String get startDate => 'Start Date';

  @override
  String get finishDate => 'Finish Date';

  @override
  String get tags => 'Tags';

  @override
  String get tagsHint => 'Fiction, Sci-Fi, Classic';

  @override
  String get genre => 'Genre';

  @override
  String get selectGenre => 'Select Genre';

  @override
  String get fiction => 'Fiction';

  @override
  String get nonFiction => 'Non-Fiction';

  @override
  String get mystery => 'Mystery';

  @override
  String get thriller => 'Thriller';

  @override
  String get romance => 'Romance';

  @override
  String get scienceFiction => 'Science Fiction';

  @override
  String get fantasy => 'Fantasy';

  @override
  String get biography => 'Biography';

  @override
  String get history => 'History';

  @override
  String get selfHelp => 'Self-Help';

  @override
  String get business => 'Business';

  @override
  String get philosophy => 'Philosophy';

  @override
  String get poetry => 'Poetry';

  @override
  String get other => 'Other';

  @override
  String get addBookImage => 'Add Book Image';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get chooseFromGallery => 'Choose from Gallery';

  @override
  String get removeImage => 'Remove Image';

  @override
  String get currentlyReading => 'Currently Reading';

  @override
  String get notes => 'Notes';

  @override
  String get addNote => 'Add Note';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get search => 'Search';

  @override
  String get filter => 'Filter';

  @override
  String get all => 'All';

  @override
  String get noBooks => 'No books yet';

  @override
  String get noBooksDescription => 'Start tracking your reading journey';

  @override
  String get recentlyAdded => 'Recently Added';

  @override
  String get toReadList => 'To Read List';

  @override
  String get favorites => 'My Favorites';

  @override
  String get totalFinished => 'Total Finished';

  @override
  String get finishedThisMonth => 'This Month';

  @override
  String get topAuthor => 'Top Author';

  @override
  String get averageTime => 'Average Time';

  @override
  String days(int count) {
    return '$count days';
  }

  @override
  String get advancedStats => 'Advanced Stats';

  @override
  String get monthlyBreakdown => 'Monthly Breakdown';

  @override
  String get tagDistribution => 'Tag Distribution';

  @override
  String get genreDistribution => 'Genre Distribution';

  @override
  String get last30Days => 'Last 30 Days';

  @override
  String get premiumRequired => 'Premium Required';

  @override
  String get premiumFeature => 'This feature is for premium members';

  @override
  String get unlockPremium => 'Unlock with Premium';

  @override
  String get getPremium => 'Get Premium';

  @override
  String get yearlySubscription => 'Yearly Subscription';

  @override
  String get lifetimePurchase => 'Lifetime Purchase';

  @override
  String get bestValue => 'Best Value';

  @override
  String get restorePurchases => 'Restore Purchases';

  @override
  String get purchaseSuccess => 'Purchase successful!';

  @override
  String get purchaseFailed => 'Purchase failed';

  @override
  String get purchaseCancelled => 'Purchase cancelled';

  @override
  String get restoreSuccess => 'Backup restored';

  @override
  String get restoreFailed => 'Restore failed';

  @override
  String get export => 'Export';

  @override
  String get exportCSV => 'Export CSV';

  @override
  String get exportPDF => 'Export PDF';

  @override
  String get backup => 'Backup';

  @override
  String get restore => 'Restore';

  @override
  String get createBackup => 'Create Backup';

  @override
  String get restoreBackup => 'Restore Backup';

  @override
  String get backupSuccess => 'Backup created';

  @override
  String get theme => 'Theme';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get about => 'About';

  @override
  String get privacy => 'Privacy Policy';

  @override
  String get terms => 'Terms of Service';

  @override
  String get version => 'Version';

  @override
  String get setGoal => 'Set Goal';

  @override
  String get editGoal => 'Edit Goal';

  @override
  String get enterGoal => 'Enter your yearly goal';

  @override
  String get confirmDelete => 'Delete this book?';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get required => 'Required';

  @override
  String get optional => 'Optional';

  @override
  String get addFinishDate => 'Add finish date?';

  @override
  String get addFinishDateDescription =>
      'This book is marked as finished but has no finish date';

  @override
  String get searchBookOnline => 'Search Online';

  @override
  String get searchOnline => 'Search Online';

  @override
  String get manualEntry => 'Manual Entry';

  @override
  String get scanBarcode => 'Scan Barcode';

  @override
  String get scanBarcodeHint => 'Scan the barcode on the back of the book';

  @override
  String get purchaseLog => 'Purchase Log';

  @override
  String get lendingInfo => 'Lending Info';

  @override
  String get purchaseDate => 'Purchase Date';

  @override
  String get platform => 'Platform';

  @override
  String get price => 'Price';

  @override
  String get borrowedDate => 'Borrowed Date';

  @override
  String get dueDate => 'Due Date';

  @override
  String get lender => 'Lender';

  @override
  String get notesOptional => 'Notes (Optional)';

  @override
  String get isbn => 'ISBN';

  @override
  String get pageCount => 'Page Count';

  @override
  String get publishedDate => 'Published Date';

  @override
  String get description => 'Description';

  @override
  String get publisher => 'Publisher';

  @override
  String get addToFavorites => 'Add to Favorites';

  @override
  String get removeFromFavorites => 'Remove from Favorites';

  @override
  String get noFavorites => 'No favorite books yet';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get selectDate => 'Select Date';

  @override
  String get today => 'Today';

  @override
  String get autoDateEnabled => 'Auto date set';

  @override
  String get currentPage => 'Current Page';

  @override
  String get readingProgress => 'Reading Progress';

  @override
  String get daysReading => 'Days reading';

  @override
  String get addPhoto => 'Add Photo';

  @override
  String get takePhotoNote => 'Take Photo for Note';

  @override
  String get choosePhotoNote => 'Choose Photo for Note';

  @override
  String get noResultsFound => 'No books found';

  @override
  String get pages => 'pages';

  @override
  String get onboarding1Title => 'Track Your Reading Journey';

  @override
  String get onboarding1Description =>
      'Keep track of all the books you read throughout the year. Set goals and monitor your progress.';

  @override
  String get onboarding2Title => 'Organize Your Library';

  @override
  String get onboarding2Description =>
      'Categorize books by status, add tags, and create your personal reading list.';

  @override
  String get onboarding3Title => 'Take Notes & Track Progress';

  @override
  String get onboarding3Description =>
      'Add notes with photos, track your reading progress, and see detailed statistics.';

  @override
  String get onboarding4Title => 'Unlock Premium Features';

  @override
  String get onboarding4Description =>
      'Get access to advanced statistics, unlimited books, and export your reading data.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get bookDetails => 'Book Details';

  @override
  String get searchMillionsOfBooks => 'Search millions of books online';

  @override
  String get unknownAuthor => 'Unknown Author';

  @override
  String get editPurchaseInfo => 'Edit Purchase Info';

  @override
  String get editLendingInfo => 'Edit Lending Info';

  @override
  String get photoNote => 'Photo note';

  @override
  String get tapHeartToAddFavorites =>
      'Tap the heart icon on any book to add it to favorites';

  @override
  String get textNote => 'Text note';

  @override
  String get noToReadBooks => 'No books in your to-read list yet';

  @override
  String get howToAddBook => 'How would you like to add a book?';

  @override
  String get searchOnlineDescription => 'Search millions of books online';

  @override
  String get manualEntryDescription => 'Enter book details manually';

  @override
  String get bookAddedSuccessfully => 'Book added successfully!';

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
  String get markAsRead => 'Mark as Read';

  @override
  String get selectFinishDate => 'Select Finish Date';

  @override
  String get updatePage => 'Update Page';

  @override
  String get pageProgress => 'Page Progress';

  @override
  String get readingGoal => 'Reading Goal';

  @override
  String get appearance => 'Appearance';

  @override
  String get data => 'Data';

  @override
  String get aboutApp => 'About';

  @override
  String get upgradeToPremium => 'Upgrade to Premium';

  @override
  String get unlockAllFeatures => 'Unlock all features';

  @override
  String get exportData => 'Export Data';

  @override
  String get exportDataSubtitle => 'Export as CSV or PDF';

  @override
  String get backupData => 'Backup';

  @override
  String get backupDataSubtitle => 'Backup your data';

  @override
  String get rateApp => 'Rate App';

  @override
  String get shareWithFriends => 'Share with Friends';

  @override
  String get feedback => 'Feedback';

  @override
  String get couldNotOpenStore => 'Could not open store';

  @override
  String get couldNotOpenEmail => 'Could not open email app';

  @override
  String get csvCreated => 'CSV file created';

  @override
  String get pdfCreated => 'PDF file created';

  @override
  String get exportError => 'Export error';

  @override
  String get pdfError => 'PDF creation error';

  @override
  String get settingsLoadError => 'Settings could not be loaded';

  @override
  String get excelCompatible => 'Excel compatible';

  @override
  String get printableReport => 'Printable report';

  @override
  String get books => 'books';

  @override
  String get inYourFavorites => 'in your favorites';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get goodEvening => 'Good evening';

  @override
  String get updatePageTitle => 'Update Page';

  @override
  String get coverPhoto => 'Cover Photo';

  @override
  String get removeCover => 'Remove Cover';

  @override
  String get completed => 'completed';

  @override
  String get seeAll => 'See All';

  @override
  String get dailyStreak => 'Daily Streak';

  @override
  String get mon => 'Mon';

  @override
  String get tue => 'Tue';

  @override
  String get wed => 'Wed';

  @override
  String get thu => 'Thu';

  @override
  String get fri => 'Fri';

  @override
  String get sat => 'Sat';

  @override
  String get sun => 'Sun';

  @override
  String streakDays(int count) {
    return '$count day streak';
  }

  @override
  String get keepItUp => 'Keep it up!';

  @override
  String get startReading => 'Start reading today!';

  @override
  String get expandYourLibrary => 'Expand your library';

  @override
  String get tips => 'Tips';

  @override
  String get tipSearchOnline =>
      'Search online to find books with cover images and details automatically';

  @override
  String get tipBarcode =>
      'Scan the barcode on the back of the book for quick entry';

  @override
  String get tipManual => 'Use manual entry for books not found online';

  @override
  String get notifications => 'Notifications';

  @override
  String get noNotifications => 'No notifications';

  @override
  String get noNotificationsDescription =>
      'You\'re all caught up! Check back later for updates.';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';

  @override
  String get noAds => 'Ad-Free Experience';

  @override
  String get noAdsDesc => 'Enjoy reading without interruptions';

  @override
  String get unlimitedBooks => 'Unlimited Books';

  @override
  String get unlimitedBooksDesc => 'Add as many books as you want';

  @override
  String get advancedStatsDesc => 'Detailed analytics and charts';

  @override
  String get cloudBackup => 'Cloud Backup';

  @override
  String get cloudBackupDesc => 'Keep your data safe and synced';

  @override
  String get pdfExport => 'PDF Export';

  @override
  String get pdfExportDesc => 'Export your book list as PDF';

  @override
  String get customThemes => 'Custom Themes';

  @override
  String get customThemesDesc => 'Personalize your reading experience';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get yearly => 'Yearly';

  @override
  String get year => 'year';

  @override
  String get subscribe => 'Subscribe Now';

  @override
  String get cancelAnytime => 'Cancel anytime';

  @override
  String get noPurchasesToRestore => 'No purchases to restore';

  @override
  String get welcomeToPremium => 'Welcome to Premium! Enjoy all features.';

  @override
  String get continueText => 'Continue';

  @override
  String get close => 'Close';

  @override
  String get yearlyPrice => '\$15.99/year';

  @override
  String get onboardingPremiumTitle => 'Unlock Your Full Potential';

  @override
  String get onboardingPremiumSubtitle =>
      'Get the most out of your reading journey';

  @override
  String get maybeLater => 'Maybe Later';

  @override
  String get sortBy => 'Sort by';

  @override
  String get recentlyAddedSort => 'Recently added';

  @override
  String get bookTitleSort => 'Book title';

  @override
  String get authorNameSort => 'Author name';

  @override
  String booksCount(int count) {
    return '$count books';
  }

  @override
  String get congratsGoalReached =>
      '🎉 Congratulations! You reached your goal!';

  @override
  String get readingStreak => 'Reading Streak';

  @override
  String get currentStreak => 'Current Streak';

  @override
  String get longestStreak => 'Longest';

  @override
  String get thisWeek => 'This Week';

  @override
  String get monthlyReading => 'Monthly Reading';

  @override
  String get detailedStats => 'Detailed Stats';

  @override
  String get totalBooks => 'Total Books';

  @override
  String get totalPages => 'Total Pages';

  @override
  String get avgPagesPerBook => 'Avg Pages/Book';

  @override
  String get avgDaysPerBook => 'Avg Days/Book';

  @override
  String get mostReadGenre => 'Most Read Genre';

  @override
  String get mostReadAuthor => 'Most Read Author';

  @override
  String get completionRate => 'Completion Rate';

  @override
  String get pagesRead => 'Pages Read';

  @override
  String percentCompleted(int percent) {
    return '$percent% completed';
  }

  @override
  String get removeCoverPhoto => 'Remove Cover';

  @override
  String get notificationTitle => 'Notification';

  @override
  String get markAsReadNotification => 'Mark as read';

  @override
  String get deleteNotification => 'Delete';

  @override
  String get colorTheme => 'Color Theme';

  @override
  String lastBackup(String date) {
    return 'Last backup: $date';
  }

  @override
  String get noBackupYet => 'No backup yet';

  @override
  String get backupNow => 'Backup';

  @override
  String get backupSubtitle => 'Backup your books to cloud';

  @override
  String get restoreNow => 'Restore';

  @override
  String get restoreSubtitle => 'Restore backup from cloud';

  @override
  String booksBackedUp(int count) {
    return '$count books backed up successfully';
  }

  @override
  String get backupFailed => 'Backup failed';

  @override
  String get restoreConfirmTitle => 'Restore Backup';

  @override
  String get restoreConfirmMessage =>
      'The backup from cloud will be restored. Your existing books will be kept, books from backup will be added. Do you want to continue?';

  @override
  String booksRestored(int count) {
    return '$count books restored successfully';
  }

  @override
  String get shareAppMessage =>
      'Try Books This Year app! Track your reading goals and manage your book collection. 📚\n\nhttps://play.google.com/store/apps/details?id=com.example.booksthisyear';

  @override
  String get shareAppSubject => 'Books This Year';

  @override
  String get feedbackEmailSubject => 'Books This Year - Feedback';

  @override
  String get feedbackEmailBody => 'Hello,\n\n';

  @override
  String get statsLoading => 'Loading statistics...';

  @override
  String get statsError => 'Could not load statistics';

  @override
  String get startReadingToday => 'Start reading today and build a streak!';

  @override
  String get booksLabel => 'Books';

  @override
  String get addFavoritesHint =>
      'Add your favorite books to favorites\nand access them easily';

  @override
  String get tapHeartHint => 'Tap the heart icon on a book card';

  @override
  String get noCurrentlyReading => 'You\'re not reading any book right now';

  @override
  String get selectBookToRead => 'Select a book and start reading';

  @override
  String get selectBook => 'Select Book →';

  @override
  String get tryDifferentKeywords =>
      'Try different keywords\nor add a new book';

  @override
  String booksPerMonthGreat(String count) {
    return 'You read $count books per month - great pace!';
  }

  @override
  String booksPerMonthSteady(String count) {
    return 'You read $count books per month - steady progress.';
  }

  @override
  String totalBooksRead(int count) {
    return 'You read $count books this year. Every book counts!';
  }

  @override
  String pagesReadInsight(int pages, int books) {
    return 'You read $pages pages - that\'s $books average books!';
  }

  @override
  String pagesPerDayBookworm(int count) {
    return '$count pages per day - bookworm!';
  }

  @override
  String pagesPerDayAverage(int count) {
    return 'You read an average of $count pages per day.';
  }

  @override
  String get addBooksForStats =>
      'Add books to create your personal statistics!';

  @override
  String get everyBookIsAStep => 'Every book is a step. Keep going!';

  @override
  String get addGenreHint =>
      'Add genres to your books\nto enrich your statistics';

  @override
  String get halfwayThere => '📚 You\'re past halfway! Keep going!';

  @override
  String get everyBookNewWorld => '✨ Every book is a new world. Keep reading!';

  @override
  String get firstStepImportant =>
      '📖 The first step is the most important. Start!';

  @override
  String goalBooksCount(int count) {
    return ' / $count books';
  }

  @override
  String tooltipBooks(int count) {
    return '$count books';
  }

  @override
  String daysCount(int count) {
    return '$count days';
  }

  @override
  String get readingStreakLabel => 'Reading streak';

  @override
  String get streakDaysLabel => 'Day Streak';

  @override
  String streakDaysFire(int count) {
    return '$count day streak! 🔥';
  }

  @override
  String keepStreakAlive(int count) {
    return 'Keep your $count day streak!';
  }

  @override
  String get didntReadToday =>
      'You haven\'t read today, don\'t lose your streak!';

  @override
  String greatStreak(int count) {
    return '🔥 $count day streak! You\'re doing amazing!';
  }

  @override
  String get goalCompleted =>
      '🎉 You completed your yearly goal! Set a new one?';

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
  String get dayMon => 'M';

  @override
  String get dayTue => 'T';

  @override
  String get dayWed => 'W';

  @override
  String get dayThu => 'T';

  @override
  String get dayFri => 'F';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'S';

  @override
  String get viewOnboarding => 'View Tutorial';

  @override
  String get tutorial => 'Tutorial';

  @override
  String get onboardingWelcomeTitle => 'Your Reading Journey\nStarts Here';

  @override
  String get onboardingWelcomeSubtitle =>
      'Track the books you read,\ntake notes and reach your goals';

  @override
  String get onboardingTrackTitle => 'Track Everything';

  @override
  String get onboardingTrackFeature1 => 'Books you\'ve read and want to read';

  @override
  String get onboardingTrackFeature2 => 'Notes and quotes';

  @override
  String get onboardingTrackFeature3 => 'Detailed reading statistics';

  @override
  String get onboardingTrackFeature4 => 'Daily reading streak';

  @override
  String get onboardingGoalTitle => 'Set Your Yearly Goal';

  @override
  String get onboardingGoalSubtitle =>
      'How many books do you want to read this year?';

  @override
  String get goalPerMonth1 => '1 per month';

  @override
  String get goalPerMonth2 => '2 per month';

  @override
  String get goalPerMonth3 => '3 per month';

  @override
  String get goalPerWeek1 => '1 per week';

  @override
  String get encouragement12 => 'Great start! Consistency is key.';

  @override
  String get encouragement24 => 'Nice goal! Half a book per week.';

  @override
  String get encouragement36 => 'Ambitious! One book every 10 days.';

  @override
  String get encouragement52 => 'Bookworm! One book per week goal.';

  @override
  String get continueReading => 'Continue Reading';

  @override
  String continueReadingMessage(String title) {
    return 'Don\'t forget to continue reading \"$title\"!';
  }

  @override
  String get congratulations => 'Congratulations! 🎉';

  @override
  String booksFinishedThisYear(int count) {
    return 'You finished $count books this year!';
  }

  @override
  String get readingSuggestion => 'Reading Suggestion';

  @override
  String booksWaitingInList(int count) {
    return '$count books are waiting in your reading list. How about starting a new one?';
  }

  @override
  String minutesAgo(int count) {
    return '$count minutes ago';
  }

  @override
  String hoursAgo(int count) {
    return '$count hours ago';
  }

  @override
  String daysAgo(int count) {
    return '$count days ago';
  }
}
