import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ru'),
    Locale('tr'),
    Locale('zh')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Books This Year'**
  String get appName;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @booksThisYear.
  ///
  /// In en, this message translates to:
  /// **'Books This Year'**
  String get booksThisYear;

  /// No description provided for @booksFinished.
  ///
  /// In en, this message translates to:
  /// **'Books Finished'**
  String get booksFinished;

  /// No description provided for @yearlyGoal.
  ///
  /// In en, this message translates to:
  /// **'Reading Goal (Yearly)'**
  String get yearlyGoal;

  /// No description provided for @booksRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count} books remaining'**
  String booksRemaining(int count);

  /// No description provided for @goalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached! 🎉'**
  String get goalReached;

  /// No description provided for @quickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick Add'**
  String get quickAdd;

  /// No description provided for @addBook.
  ///
  /// In en, this message translates to:
  /// **'Add Book'**
  String get addBook;

  /// No description provided for @editBook.
  ///
  /// In en, this message translates to:
  /// **'Edit Book'**
  String get editBook;

  /// No description provided for @bookTitle.
  ///
  /// In en, this message translates to:
  /// **'Book Title'**
  String get bookTitle;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @toRead.
  ///
  /// In en, this message translates to:
  /// **'To Read'**
  String get toRead;

  /// No description provided for @reading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get reading;

  /// No description provided for @finished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// No description provided for @abandoned.
  ///
  /// In en, this message translates to:
  /// **'Abandoned'**
  String get abandoned;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @finishDate.
  ///
  /// In en, this message translates to:
  /// **'Finish Date'**
  String get finishDate;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @tagsHint.
  ///
  /// In en, this message translates to:
  /// **'Fiction, Sci-Fi, Classic'**
  String get tagsHint;

  /// No description provided for @genre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get genre;

  /// No description provided for @selectGenre.
  ///
  /// In en, this message translates to:
  /// **'Select Genre'**
  String get selectGenre;

  /// No description provided for @fiction.
  ///
  /// In en, this message translates to:
  /// **'Fiction'**
  String get fiction;

  /// No description provided for @nonFiction.
  ///
  /// In en, this message translates to:
  /// **'Non-Fiction'**
  String get nonFiction;

  /// No description provided for @mystery.
  ///
  /// In en, this message translates to:
  /// **'Mystery'**
  String get mystery;

  /// No description provided for @thriller.
  ///
  /// In en, this message translates to:
  /// **'Thriller'**
  String get thriller;

  /// No description provided for @romance.
  ///
  /// In en, this message translates to:
  /// **'Romance'**
  String get romance;

  /// No description provided for @scienceFiction.
  ///
  /// In en, this message translates to:
  /// **'Science Fiction'**
  String get scienceFiction;

  /// No description provided for @fantasy.
  ///
  /// In en, this message translates to:
  /// **'Fantasy'**
  String get fantasy;

  /// No description provided for @biography.
  ///
  /// In en, this message translates to:
  /// **'Biography'**
  String get biography;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @selfHelp.
  ///
  /// In en, this message translates to:
  /// **'Self-Help'**
  String get selfHelp;

  /// No description provided for @business.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get business;

  /// No description provided for @philosophy.
  ///
  /// In en, this message translates to:
  /// **'Philosophy'**
  String get philosophy;

  /// No description provided for @poetry.
  ///
  /// In en, this message translates to:
  /// **'Poetry'**
  String get poetry;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @addBookImage.
  ///
  /// In en, this message translates to:
  /// **'Add Book Image'**
  String get addBookImage;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @removeImage.
  ///
  /// In en, this message translates to:
  /// **'Remove Image'**
  String get removeImage;

  /// No description provided for @currentlyReading.
  ///
  /// In en, this message translates to:
  /// **'Currently Reading'**
  String get currentlyReading;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'Add Note'**
  String get addNote;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @noBooks.
  ///
  /// In en, this message translates to:
  /// **'No books yet'**
  String get noBooks;

  /// No description provided for @noBooksDescription.
  ///
  /// In en, this message translates to:
  /// **'Start tracking your reading journey'**
  String get noBooksDescription;

  /// No description provided for @recentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently Added'**
  String get recentlyAdded;

  /// No description provided for @toReadList.
  ///
  /// In en, this message translates to:
  /// **'To Read List'**
  String get toReadList;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'My Favorites'**
  String get favorites;

  /// No description provided for @totalFinished.
  ///
  /// In en, this message translates to:
  /// **'Total Finished'**
  String get totalFinished;

  /// No description provided for @finishedThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get finishedThisMonth;

  /// No description provided for @topAuthor.
  ///
  /// In en, this message translates to:
  /// **'Top Author'**
  String get topAuthor;

  /// No description provided for @averageTime.
  ///
  /// In en, this message translates to:
  /// **'Average Time'**
  String get averageTime;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String days(int count);

  /// No description provided for @advancedStats.
  ///
  /// In en, this message translates to:
  /// **'Advanced Stats'**
  String get advancedStats;

  /// No description provided for @monthlyBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Monthly Breakdown'**
  String get monthlyBreakdown;

  /// No description provided for @tagDistribution.
  ///
  /// In en, this message translates to:
  /// **'Tag Distribution'**
  String get tagDistribution;

  /// No description provided for @genreDistribution.
  ///
  /// In en, this message translates to:
  /// **'Genre Distribution'**
  String get genreDistribution;

  /// No description provided for @last30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 Days'**
  String get last30Days;

  /// No description provided for @premiumRequired.
  ///
  /// In en, this message translates to:
  /// **'Premium Required'**
  String get premiumRequired;

  /// No description provided for @premiumFeature.
  ///
  /// In en, this message translates to:
  /// **'This feature is for premium members'**
  String get premiumFeature;

  /// No description provided for @unlockPremium.
  ///
  /// In en, this message translates to:
  /// **'Unlock with Premium'**
  String get unlockPremium;

  /// No description provided for @getPremium.
  ///
  /// In en, this message translates to:
  /// **'Get Premium'**
  String get getPremium;

  /// No description provided for @yearlySubscription.
  ///
  /// In en, this message translates to:
  /// **'Yearly Subscription'**
  String get yearlySubscription;

  /// No description provided for @lifetimePurchase.
  ///
  /// In en, this message translates to:
  /// **'Lifetime Purchase'**
  String get lifetimePurchase;

  /// No description provided for @bestValue.
  ///
  /// In en, this message translates to:
  /// **'Best Value'**
  String get bestValue;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get restorePurchases;

  /// No description provided for @purchaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase successful!'**
  String get purchaseSuccess;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed'**
  String get purchaseFailed;

  /// No description provided for @purchaseCancelled.
  ///
  /// In en, this message translates to:
  /// **'Purchase cancelled'**
  String get purchaseCancelled;

  /// No description provided for @restoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get restoreSuccess;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed'**
  String get restoreFailed;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @exportCSV.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCSV;

  /// No description provided for @exportPDF.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get exportPDF;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @createBackup.
  ///
  /// In en, this message translates to:
  /// **'Create Backup'**
  String get createBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get restoreBackup;

  /// No description provided for @backupSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup created'**
  String get backupSuccess;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get terms;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @setGoal.
  ///
  /// In en, this message translates to:
  /// **'Set Goal'**
  String get setGoal;

  /// No description provided for @editGoal.
  ///
  /// In en, this message translates to:
  /// **'Edit Goal'**
  String get editGoal;

  /// No description provided for @enterGoal.
  ///
  /// In en, this message translates to:
  /// **'Enter your yearly goal'**
  String get enterGoal;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this book?'**
  String get confirmDelete;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @addFinishDate.
  ///
  /// In en, this message translates to:
  /// **'Add finish date?'**
  String get addFinishDate;

  /// No description provided for @addFinishDateDescription.
  ///
  /// In en, this message translates to:
  /// **'This book is marked as finished but has no finish date'**
  String get addFinishDateDescription;

  /// No description provided for @searchBookOnline.
  ///
  /// In en, this message translates to:
  /// **'Search Online'**
  String get searchBookOnline;

  /// No description provided for @searchOnline.
  ///
  /// In en, this message translates to:
  /// **'Search Online'**
  String get searchOnline;

  /// No description provided for @manualEntry.
  ///
  /// In en, this message translates to:
  /// **'Manual Entry'**
  String get manualEntry;

  /// No description provided for @scanBarcode.
  ///
  /// In en, this message translates to:
  /// **'Scan Barcode'**
  String get scanBarcode;

  /// No description provided for @scanBarcodeHint.
  ///
  /// In en, this message translates to:
  /// **'Scan the barcode on the back of the book'**
  String get scanBarcodeHint;

  /// No description provided for @purchaseLog.
  ///
  /// In en, this message translates to:
  /// **'Purchase Log'**
  String get purchaseLog;

  /// No description provided for @lendingInfo.
  ///
  /// In en, this message translates to:
  /// **'Lending Info'**
  String get lendingInfo;

  /// No description provided for @purchaseDate.
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get purchaseDate;

  /// No description provided for @platform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get platform;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @borrowedDate.
  ///
  /// In en, this message translates to:
  /// **'Borrowed Date'**
  String get borrowedDate;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get dueDate;

  /// No description provided for @lender.
  ///
  /// In en, this message translates to:
  /// **'Lender'**
  String get lender;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (Optional)'**
  String get notesOptional;

  /// No description provided for @isbn.
  ///
  /// In en, this message translates to:
  /// **'ISBN'**
  String get isbn;

  /// No description provided for @pageCount.
  ///
  /// In en, this message translates to:
  /// **'Page Count'**
  String get pageCount;

  /// No description provided for @publishedDate.
  ///
  /// In en, this message translates to:
  /// **'Published Date'**
  String get publishedDate;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @publisher.
  ///
  /// In en, this message translates to:
  /// **'Publisher'**
  String get publisher;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get addToFavorites;

  /// No description provided for @removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from Favorites'**
  String get removeFromFavorites;

  /// No description provided for @noFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorite books yet'**
  String get noFavorites;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @autoDateEnabled.
  ///
  /// In en, this message translates to:
  /// **'Auto date set'**
  String get autoDateEnabled;

  /// No description provided for @currentPage.
  ///
  /// In en, this message translates to:
  /// **'Current Page'**
  String get currentPage;

  /// No description provided for @readingProgress.
  ///
  /// In en, this message translates to:
  /// **'Reading Progress'**
  String get readingProgress;

  /// No description provided for @daysReading.
  ///
  /// In en, this message translates to:
  /// **'Days reading'**
  String get daysReading;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add Photo'**
  String get addPhoto;

  /// No description provided for @takePhotoNote.
  ///
  /// In en, this message translates to:
  /// **'Take Photo for Note'**
  String get takePhotoNote;

  /// No description provided for @choosePhotoNote.
  ///
  /// In en, this message translates to:
  /// **'Choose Photo for Note'**
  String get choosePhotoNote;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No books found'**
  String get noResultsFound;

  /// No description provided for @pages.
  ///
  /// In en, this message translates to:
  /// **'pages'**
  String get pages;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Track Your Reading Journey'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Description.
  ///
  /// In en, this message translates to:
  /// **'Keep track of all the books you read throughout the year. Set goals and monitor your progress.'**
  String get onboarding1Description;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Organize Your Library'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Description.
  ///
  /// In en, this message translates to:
  /// **'Categorize books by status, add tags, and create your personal reading list.'**
  String get onboarding2Description;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Take Notes & Track Progress'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Description.
  ///
  /// In en, this message translates to:
  /// **'Add notes with photos, track your reading progress, and see detailed statistics.'**
  String get onboarding3Description;

  /// No description provided for @onboarding4Title.
  ///
  /// In en, this message translates to:
  /// **'Unlock Premium Features'**
  String get onboarding4Title;

  /// No description provided for @onboarding4Description.
  ///
  /// In en, this message translates to:
  /// **'Get access to advanced statistics, unlimited books, and export your reading data.'**
  String get onboarding4Description;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @bookDetails.
  ///
  /// In en, this message translates to:
  /// **'Book Details'**
  String get bookDetails;

  /// No description provided for @searchMillionsOfBooks.
  ///
  /// In en, this message translates to:
  /// **'Search millions of books online'**
  String get searchMillionsOfBooks;

  /// No description provided for @unknownAuthor.
  ///
  /// In en, this message translates to:
  /// **'Unknown Author'**
  String get unknownAuthor;

  /// No description provided for @editPurchaseInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit Purchase Info'**
  String get editPurchaseInfo;

  /// No description provided for @editLendingInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit Lending Info'**
  String get editLendingInfo;

  /// No description provided for @photoNote.
  ///
  /// In en, this message translates to:
  /// **'Photo note'**
  String get photoNote;

  /// No description provided for @tapHeartToAddFavorites.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart icon on any book to add it to favorites'**
  String get tapHeartToAddFavorites;

  /// No description provided for @textNote.
  ///
  /// In en, this message translates to:
  /// **'Text note'**
  String get textNote;

  /// No description provided for @noToReadBooks.
  ///
  /// In en, this message translates to:
  /// **'No books in your to-read list yet'**
  String get noToReadBooks;

  /// No description provided for @howToAddBook.
  ///
  /// In en, this message translates to:
  /// **'How would you like to add a book?'**
  String get howToAddBook;

  /// No description provided for @searchOnlineDescription.
  ///
  /// In en, this message translates to:
  /// **'Search millions of books online'**
  String get searchOnlineDescription;

  /// No description provided for @manualEntryDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter book details manually'**
  String get manualEntryDescription;

  /// No description provided for @bookAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Book added successfully!'**
  String get bookAddedSuccessfully;

  /// No description provided for @bookStatusUpdated.
  ///
  /// In en, this message translates to:
  /// **'Book status updated!'**
  String get bookStatusUpdated;

  /// No description provided for @bookAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Book Already Exists'**
  String get bookAlreadyExists;

  /// No description provided for @bookAlreadyExistsMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" is already in your library as \"{currentStatus}\". Would you like to change it to \"{newStatus}\"?'**
  String bookAlreadyExistsMessage(
      String title, String currentStatus, String newStatus);

  /// No description provided for @changeStatus.
  ///
  /// In en, this message translates to:
  /// **'Change Status'**
  String get changeStatus;

  /// No description provided for @markAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as Read'**
  String get markAsRead;

  /// No description provided for @selectFinishDate.
  ///
  /// In en, this message translates to:
  /// **'Select Finish Date'**
  String get selectFinishDate;

  /// No description provided for @updatePage.
  ///
  /// In en, this message translates to:
  /// **'Update Page'**
  String get updatePage;

  /// No description provided for @pageProgress.
  ///
  /// In en, this message translates to:
  /// **'Page Progress'**
  String get pageProgress;

  /// No description provided for @readingGoal.
  ///
  /// In en, this message translates to:
  /// **'Reading Goal'**
  String get readingGoal;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @data.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get data;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutApp;

  /// No description provided for @upgradeToPremium.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get upgradeToPremium;

  /// No description provided for @unlockAllFeatures.
  ///
  /// In en, this message translates to:
  /// **'Unlock all features'**
  String get unlockAllFeatures;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get exportData;

  /// No description provided for @exportDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Export as CSV or PDF'**
  String get exportDataSubtitle;

  /// No description provided for @backupData.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupData;

  /// No description provided for @backupDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Backup your data'**
  String get backupDataSubtitle;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get rateApp;

  /// No description provided for @shareWithFriends.
  ///
  /// In en, this message translates to:
  /// **'Share with Friends'**
  String get shareWithFriends;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @couldNotOpenStore.
  ///
  /// In en, this message translates to:
  /// **'Could not open store'**
  String get couldNotOpenStore;

  /// No description provided for @couldNotOpenEmail.
  ///
  /// In en, this message translates to:
  /// **'Could not open email app'**
  String get couldNotOpenEmail;

  /// No description provided for @csvCreated.
  ///
  /// In en, this message translates to:
  /// **'CSV file created'**
  String get csvCreated;

  /// No description provided for @pdfCreated.
  ///
  /// In en, this message translates to:
  /// **'PDF file created'**
  String get pdfCreated;

  /// No description provided for @exportError.
  ///
  /// In en, this message translates to:
  /// **'Export error'**
  String get exportError;

  /// No description provided for @pdfError.
  ///
  /// In en, this message translates to:
  /// **'PDF creation error'**
  String get pdfError;

  /// No description provided for @settingsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Settings could not be loaded'**
  String get settingsLoadError;

  /// No description provided for @excelCompatible.
  ///
  /// In en, this message translates to:
  /// **'Excel compatible'**
  String get excelCompatible;

  /// No description provided for @printableReport.
  ///
  /// In en, this message translates to:
  /// **'Printable report'**
  String get printableReport;

  /// No description provided for @books.
  ///
  /// In en, this message translates to:
  /// **'books'**
  String get books;

  /// No description provided for @inYourFavorites.
  ///
  /// In en, this message translates to:
  /// **'in your favorites'**
  String get inYourFavorites;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @updatePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Page'**
  String get updatePageTitle;

  /// No description provided for @coverPhoto.
  ///
  /// In en, this message translates to:
  /// **'Cover Photo'**
  String get coverPhoto;

  /// No description provided for @removeCover.
  ///
  /// In en, this message translates to:
  /// **'Remove Cover'**
  String get removeCover;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'completed'**
  String get completed;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @dailyStreak.
  ///
  /// In en, this message translates to:
  /// **'Daily Streak'**
  String get dailyStreak;

  /// No description provided for @mon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get mon;

  /// No description provided for @tue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tue;

  /// No description provided for @wed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wed;

  /// No description provided for @thu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thu;

  /// No description provided for @fri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get fri;

  /// No description provided for @sat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get sat;

  /// No description provided for @sun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sun;

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{count} day streak'**
  String streakDays(int count);

  /// No description provided for @keepItUp.
  ///
  /// In en, this message translates to:
  /// **'Keep it up!'**
  String get keepItUp;

  /// No description provided for @startReading.
  ///
  /// In en, this message translates to:
  /// **'Start reading today!'**
  String get startReading;

  /// No description provided for @expandYourLibrary.
  ///
  /// In en, this message translates to:
  /// **'Expand your library'**
  String get expandYourLibrary;

  /// No description provided for @tips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get tips;

  /// No description provided for @tipSearchOnline.
  ///
  /// In en, this message translates to:
  /// **'Search online to find books with cover images and details automatically'**
  String get tipSearchOnline;

  /// No description provided for @tipBarcode.
  ///
  /// In en, this message translates to:
  /// **'Scan the barcode on the back of the book for quick entry'**
  String get tipBarcode;

  /// No description provided for @tipManual.
  ///
  /// In en, this message translates to:
  /// **'Use manual entry for books not found online'**
  String get tipManual;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// No description provided for @noNotificationsDescription.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up! Check back later for updates.'**
  String get noNotificationsDescription;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @noAds.
  ///
  /// In en, this message translates to:
  /// **'Ad-Free Experience'**
  String get noAds;

  /// No description provided for @noAdsDesc.
  ///
  /// In en, this message translates to:
  /// **'Enjoy reading without interruptions'**
  String get noAdsDesc;

  /// No description provided for @unlimitedBooks.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Books'**
  String get unlimitedBooks;

  /// No description provided for @unlimitedBooksDesc.
  ///
  /// In en, this message translates to:
  /// **'Add as many books as you want'**
  String get unlimitedBooksDesc;

  /// No description provided for @advancedStatsDesc.
  ///
  /// In en, this message translates to:
  /// **'Detailed analytics and charts'**
  String get advancedStatsDesc;

  /// No description provided for @cloudBackup.
  ///
  /// In en, this message translates to:
  /// **'Cloud Backup'**
  String get cloudBackup;

  /// No description provided for @cloudBackupDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep your data safe and synced'**
  String get cloudBackupDesc;

  /// No description provided for @pdfExport.
  ///
  /// In en, this message translates to:
  /// **'PDF Export'**
  String get pdfExport;

  /// No description provided for @pdfExportDesc.
  ///
  /// In en, this message translates to:
  /// **'Export your book list as PDF'**
  String get pdfExportDesc;

  /// No description provided for @customThemes.
  ///
  /// In en, this message translates to:
  /// **'Custom Themes'**
  String get customThemes;

  /// No description provided for @customThemesDesc.
  ///
  /// In en, this message translates to:
  /// **'Personalize your reading experience'**
  String get customThemesDesc;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'year'**
  String get year;

  /// No description provided for @subscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe Now'**
  String get subscribe;

  /// No description provided for @cancelAnytime.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime'**
  String get cancelAnytime;

  /// No description provided for @noPurchasesToRestore.
  ///
  /// In en, this message translates to:
  /// **'No purchases to restore'**
  String get noPurchasesToRestore;

  /// No description provided for @welcomeToPremium.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Premium! Enjoy all features.'**
  String get welcomeToPremium;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @yearlyPrice.
  ///
  /// In en, this message translates to:
  /// **'\$15.99/year'**
  String get yearlyPrice;

  /// No description provided for @onboardingPremiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock Your Full Potential'**
  String get onboardingPremiumTitle;

  /// No description provided for @onboardingPremiumSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get the most out of your reading journey'**
  String get onboardingPremiumSubtitle;

  /// No description provided for @maybeLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe Later'**
  String get maybeLater;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @recentlyAddedSort.
  ///
  /// In en, this message translates to:
  /// **'Recently added'**
  String get recentlyAddedSort;

  /// No description provided for @bookTitleSort.
  ///
  /// In en, this message translates to:
  /// **'Book title'**
  String get bookTitleSort;

  /// No description provided for @authorNameSort.
  ///
  /// In en, this message translates to:
  /// **'Author name'**
  String get authorNameSort;

  /// No description provided for @booksCount.
  ///
  /// In en, this message translates to:
  /// **'{count} books'**
  String booksCount(int count);

  /// No description provided for @congratsGoalReached.
  ///
  /// In en, this message translates to:
  /// **'🎉 Congratulations! You reached your goal!'**
  String get congratsGoalReached;

  /// No description provided for @readingStreak.
  ///
  /// In en, this message translates to:
  /// **'Reading Streak'**
  String get readingStreak;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get currentStreak;

  /// No description provided for @longestStreak.
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get longestStreak;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @monthlyReading.
  ///
  /// In en, this message translates to:
  /// **'Monthly Reading'**
  String get monthlyReading;

  /// No description provided for @detailedStats.
  ///
  /// In en, this message translates to:
  /// **'Detailed Stats'**
  String get detailedStats;

  /// No description provided for @totalBooks.
  ///
  /// In en, this message translates to:
  /// **'Total Books'**
  String get totalBooks;

  /// No description provided for @totalPages.
  ///
  /// In en, this message translates to:
  /// **'Total Pages'**
  String get totalPages;

  /// No description provided for @avgPagesPerBook.
  ///
  /// In en, this message translates to:
  /// **'Avg Pages/Book'**
  String get avgPagesPerBook;

  /// No description provided for @avgDaysPerBook.
  ///
  /// In en, this message translates to:
  /// **'Avg Days/Book'**
  String get avgDaysPerBook;

  /// No description provided for @mostReadGenre.
  ///
  /// In en, this message translates to:
  /// **'Most Read Genre'**
  String get mostReadGenre;

  /// No description provided for @mostReadAuthor.
  ///
  /// In en, this message translates to:
  /// **'Most Read Author'**
  String get mostReadAuthor;

  /// No description provided for @completionRate.
  ///
  /// In en, this message translates to:
  /// **'Completion Rate'**
  String get completionRate;

  /// No description provided for @pagesRead.
  ///
  /// In en, this message translates to:
  /// **'Pages Read'**
  String get pagesRead;

  /// No description provided for @percentCompleted.
  ///
  /// In en, this message translates to:
  /// **'{percent}% completed'**
  String percentCompleted(int percent);

  /// No description provided for @removeCoverPhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove Cover'**
  String get removeCoverPhoto;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notificationTitle;

  /// No description provided for @markAsReadNotification.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get markAsReadNotification;

  /// No description provided for @deleteNotification.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteNotification;

  /// No description provided for @colorTheme.
  ///
  /// In en, this message translates to:
  /// **'Color Theme'**
  String get colorTheme;

  /// No description provided for @lastBackup.
  ///
  /// In en, this message translates to:
  /// **'Last backup: {date}'**
  String lastBackup(String date);

  /// No description provided for @noBackupYet.
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get noBackupYet;

  /// No description provided for @backupNow.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupNow;

  /// No description provided for @backupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Backup your books to cloud'**
  String get backupSubtitle;

  /// No description provided for @restoreNow.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreNow;

  /// No description provided for @restoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore backup from cloud'**
  String get restoreSubtitle;

  /// No description provided for @booksBackedUp.
  ///
  /// In en, this message translates to:
  /// **'{count} books backed up successfully'**
  String booksBackedUp(int count);

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed'**
  String get backupFailed;

  /// No description provided for @restoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get restoreConfirmTitle;

  /// No description provided for @restoreConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'The backup from cloud will be restored. Your existing books will be kept, books from backup will be added. Do you want to continue?'**
  String get restoreConfirmMessage;

  /// No description provided for @booksRestored.
  ///
  /// In en, this message translates to:
  /// **'{count} books restored successfully'**
  String booksRestored(int count);

  /// No description provided for @shareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Try Books This Year app! Track your reading goals and manage your book collection. 📚\n\nhttps://play.google.com/store/apps/details?id=com.example.booksthisyear'**
  String get shareAppMessage;

  /// No description provided for @shareAppSubject.
  ///
  /// In en, this message translates to:
  /// **'Books This Year'**
  String get shareAppSubject;

  /// No description provided for @feedbackEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'Books This Year - Feedback'**
  String get feedbackEmailSubject;

  /// No description provided for @feedbackEmailBody.
  ///
  /// In en, this message translates to:
  /// **'Hello,\n\n'**
  String get feedbackEmailBody;

  /// No description provided for @statsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading statistics...'**
  String get statsLoading;

  /// No description provided for @statsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load statistics'**
  String get statsError;

  /// No description provided for @startReadingToday.
  ///
  /// In en, this message translates to:
  /// **'Start reading today and build a streak!'**
  String get startReadingToday;

  /// No description provided for @booksLabel.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get booksLabel;

  /// No description provided for @addFavoritesHint.
  ///
  /// In en, this message translates to:
  /// **'Add your favorite books to favorites\nand access them easily'**
  String get addFavoritesHint;

  /// No description provided for @tapHeartHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart icon on a book card'**
  String get tapHeartHint;

  /// No description provided for @noCurrentlyReading.
  ///
  /// In en, this message translates to:
  /// **'You\'re not reading any book right now'**
  String get noCurrentlyReading;

  /// No description provided for @selectBookToRead.
  ///
  /// In en, this message translates to:
  /// **'Select a book and start reading'**
  String get selectBookToRead;

  /// No description provided for @selectBook.
  ///
  /// In en, this message translates to:
  /// **'Select Book →'**
  String get selectBook;

  /// No description provided for @tryDifferentKeywords.
  ///
  /// In en, this message translates to:
  /// **'Try different keywords\nor add a new book'**
  String get tryDifferentKeywords;

  /// No description provided for @booksPerMonthGreat.
  ///
  /// In en, this message translates to:
  /// **'You read {count} books per month - great pace!'**
  String booksPerMonthGreat(String count);

  /// No description provided for @booksPerMonthSteady.
  ///
  /// In en, this message translates to:
  /// **'You read {count} books per month - steady progress.'**
  String booksPerMonthSteady(String count);

  /// No description provided for @totalBooksRead.
  ///
  /// In en, this message translates to:
  /// **'You read {count} books this year. Every book counts!'**
  String totalBooksRead(int count);

  /// No description provided for @pagesReadInsight.
  ///
  /// In en, this message translates to:
  /// **'You read {pages} pages - that\'s {books} average books!'**
  String pagesReadInsight(int pages, int books);

  /// No description provided for @pagesPerDayBookworm.
  ///
  /// In en, this message translates to:
  /// **'{count} pages per day - bookworm!'**
  String pagesPerDayBookworm(int count);

  /// No description provided for @pagesPerDayAverage.
  ///
  /// In en, this message translates to:
  /// **'You read an average of {count} pages per day.'**
  String pagesPerDayAverage(int count);

  /// No description provided for @addBooksForStats.
  ///
  /// In en, this message translates to:
  /// **'Add books to create your personal statistics!'**
  String get addBooksForStats;

  /// No description provided for @everyBookIsAStep.
  ///
  /// In en, this message translates to:
  /// **'Every book is a step. Keep going!'**
  String get everyBookIsAStep;

  /// No description provided for @addGenreHint.
  ///
  /// In en, this message translates to:
  /// **'Add genres to your books\nto enrich your statistics'**
  String get addGenreHint;

  /// No description provided for @halfwayThere.
  ///
  /// In en, this message translates to:
  /// **'📚 You\'re past halfway! Keep going!'**
  String get halfwayThere;

  /// No description provided for @everyBookNewWorld.
  ///
  /// In en, this message translates to:
  /// **'✨ Every book is a new world. Keep reading!'**
  String get everyBookNewWorld;

  /// No description provided for @firstStepImportant.
  ///
  /// In en, this message translates to:
  /// **'📖 The first step is the most important. Start!'**
  String get firstStepImportant;

  /// No description provided for @goalBooksCount.
  ///
  /// In en, this message translates to:
  /// **' / {count} books'**
  String goalBooksCount(int count);

  /// No description provided for @tooltipBooks.
  ///
  /// In en, this message translates to:
  /// **'{count} books'**
  String tooltipBooks(int count);

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String daysCount(int count);

  /// No description provided for @readingStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Reading streak'**
  String get readingStreakLabel;

  /// No description provided for @streakDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Day Streak'**
  String get streakDaysLabel;

  /// No description provided for @streakDaysFire.
  ///
  /// In en, this message translates to:
  /// **'{count} day streak! 🔥'**
  String streakDaysFire(int count);

  /// No description provided for @keepStreakAlive.
  ///
  /// In en, this message translates to:
  /// **'Keep your {count} day streak!'**
  String keepStreakAlive(int count);

  /// No description provided for @didntReadToday.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t read today, don\'t lose your streak!'**
  String get didntReadToday;

  /// No description provided for @greatStreak.
  ///
  /// In en, this message translates to:
  /// **'🔥 {count} day streak! You\'re doing amazing!'**
  String greatStreak(int count);

  /// No description provided for @goalCompleted.
  ///
  /// In en, this message translates to:
  /// **'🎉 You completed your yearly goal! Set a new one?'**
  String get goalCompleted;

  /// No description provided for @monthJan.
  ///
  /// In en, this message translates to:
  /// **'J'**
  String get monthJan;

  /// No description provided for @monthFeb.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get monthFeb;

  /// No description provided for @monthMar.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get monthMar;

  /// No description provided for @monthApr.
  ///
  /// In en, this message translates to:
  /// **'A'**
  String get monthApr;

  /// No description provided for @monthMay.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get monthMay;

  /// No description provided for @monthJun.
  ///
  /// In en, this message translates to:
  /// **'J'**
  String get monthJun;

  /// No description provided for @monthJul.
  ///
  /// In en, this message translates to:
  /// **'J'**
  String get monthJul;

  /// No description provided for @monthAug.
  ///
  /// In en, this message translates to:
  /// **'A'**
  String get monthAug;

  /// No description provided for @monthSep.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get monthSep;

  /// No description provided for @monthOct.
  ///
  /// In en, this message translates to:
  /// **'O'**
  String get monthOct;

  /// No description provided for @monthNov.
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get monthNov;

  /// No description provided for @monthDec.
  ///
  /// In en, this message translates to:
  /// **'D'**
  String get monthDec;

  /// No description provided for @dayMon.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get dayMon;

  /// No description provided for @dayTue.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get dayTue;

  /// No description provided for @dayWed.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get dayWed;

  /// No description provided for @dayThu.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get dayThu;

  /// No description provided for @dayFri.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get dayFri;

  /// No description provided for @daySat.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get daySat;

  /// No description provided for @daySun.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get daySun;

  /// No description provided for @viewOnboarding.
  ///
  /// In en, this message translates to:
  /// **'View Tutorial'**
  String get viewOnboarding;

  /// No description provided for @tutorial.
  ///
  /// In en, this message translates to:
  /// **'Tutorial'**
  String get tutorial;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Reading Journey\nStarts Here'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track the books you read,\ntake notes and reach your goals'**
  String get onboardingWelcomeSubtitle;

  /// No description provided for @onboardingTrackTitle.
  ///
  /// In en, this message translates to:
  /// **'Track Everything'**
  String get onboardingTrackTitle;

  /// No description provided for @onboardingTrackFeature1.
  ///
  /// In en, this message translates to:
  /// **'Books you\'ve read and want to read'**
  String get onboardingTrackFeature1;

  /// No description provided for @onboardingTrackFeature2.
  ///
  /// In en, this message translates to:
  /// **'Notes and quotes'**
  String get onboardingTrackFeature2;

  /// No description provided for @onboardingTrackFeature3.
  ///
  /// In en, this message translates to:
  /// **'Detailed reading statistics'**
  String get onboardingTrackFeature3;

  /// No description provided for @onboardingTrackFeature4.
  ///
  /// In en, this message translates to:
  /// **'Daily reading streak'**
  String get onboardingTrackFeature4;

  /// No description provided for @onboardingGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Your Yearly Goal'**
  String get onboardingGoalTitle;

  /// No description provided for @onboardingGoalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How many books do you want to read this year?'**
  String get onboardingGoalSubtitle;

  /// No description provided for @goalPerMonth1.
  ///
  /// In en, this message translates to:
  /// **'1 per month'**
  String get goalPerMonth1;

  /// No description provided for @goalPerMonth2.
  ///
  /// In en, this message translates to:
  /// **'2 per month'**
  String get goalPerMonth2;

  /// No description provided for @goalPerMonth3.
  ///
  /// In en, this message translates to:
  /// **'3 per month'**
  String get goalPerMonth3;

  /// No description provided for @goalPerWeek1.
  ///
  /// In en, this message translates to:
  /// **'1 per week'**
  String get goalPerWeek1;

  /// No description provided for @encouragement12.
  ///
  /// In en, this message translates to:
  /// **'Great start! Consistency is key.'**
  String get encouragement12;

  /// No description provided for @encouragement24.
  ///
  /// In en, this message translates to:
  /// **'Nice goal! Half a book per week.'**
  String get encouragement24;

  /// No description provided for @encouragement36.
  ///
  /// In en, this message translates to:
  /// **'Ambitious! One book every 10 days.'**
  String get encouragement36;

  /// No description provided for @encouragement52.
  ///
  /// In en, this message translates to:
  /// **'Bookworm! One book per week goal.'**
  String get encouragement52;

  /// No description provided for @continueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReading;

  /// No description provided for @continueReadingMessage.
  ///
  /// In en, this message translates to:
  /// **'Don\'t forget to continue reading \"{title}\"!'**
  String continueReadingMessage(String title);

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! 🎉'**
  String get congratulations;

  /// No description provided for @booksFinishedThisYear.
  ///
  /// In en, this message translates to:
  /// **'You finished {count} books this year!'**
  String booksFinishedThisYear(int count);

  /// No description provided for @readingSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Reading Suggestion'**
  String get readingSuggestion;

  /// No description provided for @booksWaitingInList.
  ///
  /// In en, this message translates to:
  /// **'{count} books are waiting in your reading list. How about starting a new one?'**
  String booksWaitingInList(int count);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} minutes ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} hours ago'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String daysAgo(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'en',
        'es',
        'fr',
        'ru',
        'tr',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
