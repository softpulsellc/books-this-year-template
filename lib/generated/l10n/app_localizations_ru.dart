// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Книги в Этом Году';

  @override
  String get home => 'Главная';

  @override
  String get library => 'Библиотека';

  @override
  String get stats => 'Статистика';

  @override
  String get settings => 'Настройки';

  @override
  String get booksThisYear => 'Книги в Этом Году';

  @override
  String get booksFinished => 'Прочитано Книг';

  @override
  String get yearlyGoal => 'Цель Чтения (Годовая)';

  @override
  String booksRemaining(int count) {
    return 'Осталось $count книг';
  }

  @override
  String get goalReached => 'Цель достигнута! 🎉';

  @override
  String get quickAdd => 'Быстрое Добавление';

  @override
  String get addBook => 'Добавить Книгу';

  @override
  String get editBook => 'Редактировать Книгу';

  @override
  String get bookTitle => 'Название Книги';

  @override
  String get author => 'Автор';

  @override
  String get status => 'Статус';

  @override
  String get toRead => 'К Прочтению';

  @override
  String get reading => 'Читаю';

  @override
  String get finished => 'Прочитано';

  @override
  String get abandoned => 'Заброшено';

  @override
  String get startDate => 'Дата Начала';

  @override
  String get finishDate => 'Дата Окончания';

  @override
  String get tags => 'Теги';

  @override
  String get tagsHint => 'Фантастика, Научная Фантастика, Классика';

  @override
  String get genre => 'Жанр';

  @override
  String get selectGenre => 'Выбрать Жанр';

  @override
  String get fiction => 'Художественная Литература';

  @override
  String get nonFiction => 'Нехудожественная Литература';

  @override
  String get mystery => 'Детектив';

  @override
  String get thriller => 'Триллер';

  @override
  String get romance => 'Романтика';

  @override
  String get scienceFiction => 'Научная Фантастика';

  @override
  String get fantasy => 'Фэнтези';

  @override
  String get biography => 'Биография';

  @override
  String get history => 'История';

  @override
  String get selfHelp => 'Саморазвитие';

  @override
  String get business => 'Бизнес';

  @override
  String get philosophy => 'Философия';

  @override
  String get poetry => 'Поэзия';

  @override
  String get other => 'Другое';

  @override
  String get addBookImage => 'Добавить Изображение Книги';

  @override
  String get takePhoto => 'Сделать Фото';

  @override
  String get chooseFromGallery => 'Выбрать из Галереи';

  @override
  String get removeImage => 'Удалить Изображение';

  @override
  String get currentlyReading => 'Сейчас Читаю';

  @override
  String get notes => 'Заметки';

  @override
  String get addNote => 'Добавить Заметку';

  @override
  String get save => 'Сохранить';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get search => 'Поиск';

  @override
  String get filter => 'Фильтр';

  @override
  String get all => 'Все';

  @override
  String get noBooks => 'Пока нет книг';

  @override
  String get noBooksDescription => 'Начните отслеживать свое чтение';

  @override
  String get recentlyAdded => 'Недавно Добавленные';

  @override
  String get toReadList => 'Список для Чтения';

  @override
  String get favorites => 'Мои Избранные';

  @override
  String get totalFinished => 'Всего Прочитано';

  @override
  String get finishedThisMonth => 'В Этом Месяце';

  @override
  String get topAuthor => 'Топ Автор';

  @override
  String get averageTime => 'Среднее Время';

  @override
  String days(int count) {
    return '$count дней';
  }

  @override
  String get advancedStats => 'Расширенная Статистика';

  @override
  String get monthlyBreakdown => 'Разбивка по Месяцам';

  @override
  String get tagDistribution => 'Распределение Тегов';

  @override
  String get genreDistribution => 'Распределение Жанров';

  @override
  String get last30Days => 'Последние 30 Дней';

  @override
  String get premiumRequired => 'Требуется Premium';

  @override
  String get premiumFeature => 'Эта функция доступна для премиум-пользователей';

  @override
  String get unlockPremium => 'Разблокировать с Premium';

  @override
  String get getPremium => 'Получить Premium';

  @override
  String get yearlySubscription => 'Годовая Подписка';

  @override
  String get lifetimePurchase => 'Пожизненная Покупка';

  @override
  String get bestValue => 'Лучшее Предложение';

  @override
  String get restorePurchases => 'Восстановить Покупки';

  @override
  String get purchaseSuccess => 'Покупка успешна!';

  @override
  String get purchaseFailed => 'Покупка не удалась';

  @override
  String get purchaseCancelled => 'Покупка отменена';

  @override
  String get restoreSuccess => 'Резервная копия восстановлена';

  @override
  String get restoreFailed => 'Ошибка восстановления';

  @override
  String get export => 'Экспорт';

  @override
  String get exportCSV => 'Экспорт CSV';

  @override
  String get exportPDF => 'Экспорт PDF';

  @override
  String get backup => 'Резервная Копия';

  @override
  String get restore => 'Восстановить';

  @override
  String get createBackup => 'Создать Резервную Копию';

  @override
  String get restoreBackup => 'Восстановить Резервную Копию';

  @override
  String get backupSuccess => 'Резервная копия создана';

  @override
  String get theme => 'Тема';

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Темная';

  @override
  String get language => 'Язык';

  @override
  String get about => 'О Приложении';

  @override
  String get privacy => 'Политика Конфиденциальности';

  @override
  String get terms => 'Условия Использования';

  @override
  String get version => 'Версия';

  @override
  String get setGoal => 'Установить Цель';

  @override
  String get editGoal => 'Изменить Цель';

  @override
  String get enterGoal => 'Введите вашу годовую цель';

  @override
  String get confirmDelete => 'Удалить эту книгу?';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Нет';

  @override
  String get required => 'Обязательно';

  @override
  String get optional => 'Необязательно';

  @override
  String get addFinishDate => 'Добавить дату окончания?';

  @override
  String get addFinishDateDescription =>
      'Эта книга отмечена как прочитанная, но не имеет даты окончания';

  @override
  String get searchBookOnline => 'Поиск Книги Онлайн';

  @override
  String get searchOnline => 'Поиск Онлайн';

  @override
  String get manualEntry => 'Ручной Ввод';

  @override
  String get scanBarcode => 'Сканировать Штрих-код';

  @override
  String get scanBarcodeHint =>
      'Отсканируйте штрих-код на обратной стороне книги';

  @override
  String get purchaseLog => 'Журнал Покупок';

  @override
  String get lendingInfo => 'Информация о Займе';

  @override
  String get purchaseDate => 'Дата Покупки';

  @override
  String get platform => 'Платформа';

  @override
  String get price => 'Цена';

  @override
  String get borrowedDate => 'Дата Займа';

  @override
  String get dueDate => 'Срок Возврата';

  @override
  String get lender => 'Заимодавец';

  @override
  String get notesOptional => 'Заметки (Необязательно)';

  @override
  String get isbn => 'ISBN';

  @override
  String get pageCount => 'Количество Страниц';

  @override
  String get publishedDate => 'Дата Публикации';

  @override
  String get description => 'Описание';

  @override
  String get publisher => 'Издательство';

  @override
  String get addToFavorites => 'Добавить в Избранное';

  @override
  String get removeFromFavorites => 'Удалить из Избранного';

  @override
  String get noFavorites => 'Пока нет избранных книг';

  @override
  String get camera => 'Камера';

  @override
  String get gallery => 'Галерея';

  @override
  String get selectDate => 'Выбрать Дату';

  @override
  String get today => 'Сегодня';

  @override
  String get autoDateEnabled => 'Автоматическая дата установлена';

  @override
  String get currentPage => 'Текущая Страница';

  @override
  String get readingProgress => 'Прогресс Чтения';

  @override
  String get daysReading => 'Дней чтения';

  @override
  String get addPhoto => 'Добавить Фото';

  @override
  String get takePhotoNote => 'Сделать Фото для Заметки';

  @override
  String get choosePhotoNote => 'Выбрать Фото для Заметки';

  @override
  String get noResultsFound => 'Книги не найдены';

  @override
  String get pages => 'страниц';

  @override
  String get onboarding1Title => 'Отслеживайте Свой Путь Чтения';

  @override
  String get onboarding1Description =>
      'Ведите учет всех книг, которые вы читаете в течение года. Ставьте цели и следите за своим прогрессом.';

  @override
  String get onboarding2Title => 'Организуйте Свою Библиотеку';

  @override
  String get onboarding2Description =>
      'Категоризируйте книги по статусу, добавляйте теги и создавайте свой личный список для чтения.';

  @override
  String get onboarding3Title => 'Делайте Заметки и Отслеживайте Прогресс';

  @override
  String get onboarding3Description =>
      'Добавляйте заметки с фотографиями, отслеживайте прогресс чтения и просматривайте подробную статистику.';

  @override
  String get onboarding4Title => 'Разблокируйте Premium Функции';

  @override
  String get onboarding4Description =>
      'Получите доступ к расширенной статистике, неограниченному количеству книг и экспорту данных о чтении.';

  @override
  String get getStarted => 'Начать';

  @override
  String get next => 'Далее';

  @override
  String get skip => 'Пропустить';

  @override
  String get bookDetails => 'Детали Книги';

  @override
  String get searchMillionsOfBooks => 'Ищите миллионы книг онлайн';

  @override
  String get unknownAuthor => 'Неизвестный Автор';

  @override
  String get editPurchaseInfo => 'Редактировать Информацию о Покупке';

  @override
  String get editLendingInfo => 'Редактировать Информацию о Займе';

  @override
  String get photoNote => 'Фото заметка';

  @override
  String get tapHeartToAddFavorites =>
      'Нажмите на значок сердца на любой книге, чтобы добавить в избранное';

  @override
  String get textNote => 'Текстовая заметка';

  @override
  String get noToReadBooks => 'В вашем списке для чтения пока нет книг';

  @override
  String get howToAddBook => 'Как вы хотите добавить книгу?';

  @override
  String get searchOnlineDescription => 'Ищите миллионы книг онлайн';

  @override
  String get manualEntryDescription => 'Введите данные книги вручную';

  @override
  String get bookAddedSuccessfully => 'Книга успешно добавлена!';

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
  String get markAsRead => 'Отметить как Прочитанное';

  @override
  String get selectFinishDate => 'Выбрать Дату Окончания';

  @override
  String get updatePage => 'Обновить Страницу';

  @override
  String get pageProgress => 'Прогресс Страницы';

  @override
  String get readingGoal => 'Цель Чтения';

  @override
  String get appearance => 'Внешний Вид';

  @override
  String get data => 'Данные';

  @override
  String get aboutApp => 'О Приложении';

  @override
  String get upgradeToPremium => 'Перейти на Premium';

  @override
  String get unlockAllFeatures => 'Разблокировать все функции';

  @override
  String get exportData => 'Экспорт Данных';

  @override
  String get exportDataSubtitle => 'Экспорт в CSV или PDF';

  @override
  String get backupData => 'Резервная Копия';

  @override
  String get backupDataSubtitle => 'Создать резервную копию данных';

  @override
  String get rateApp => 'Оценить Приложение';

  @override
  String get shareWithFriends => 'Поделиться с Друзьями';

  @override
  String get feedback => 'Обратная Связь';

  @override
  String get couldNotOpenStore => 'Не удалось открыть магазин';

  @override
  String get couldNotOpenEmail => 'Не удалось открыть почту';

  @override
  String get csvCreated => 'CSV файл создан';

  @override
  String get pdfCreated => 'PDF файл создан';

  @override
  String get exportError => 'Ошибка экспорта';

  @override
  String get pdfError => 'Ошибка создания PDF';

  @override
  String get settingsLoadError => 'Не удалось загрузить настройки';

  @override
  String get excelCompatible => 'Совместимо с Excel';

  @override
  String get printableReport => 'Печатный отчет';

  @override
  String get books => 'книг';

  @override
  String get inYourFavorites => 'в избранном';

  @override
  String get goodMorning => 'Доброе утро';

  @override
  String get goodAfternoon => 'Добрый день';

  @override
  String get goodEvening => 'Добрый вечер';

  @override
  String get updatePageTitle => 'Обновить Страницу';

  @override
  String get coverPhoto => 'Фото Обложки';

  @override
  String get removeCover => 'Удалить Обложку';

  @override
  String get completed => 'завершено';

  @override
  String get seeAll => 'Смотреть Все';

  @override
  String get dailyStreak => 'Ежедневная Серия';

  @override
  String get mon => 'Пн';

  @override
  String get tue => 'Вт';

  @override
  String get wed => 'Ср';

  @override
  String get thu => 'Чт';

  @override
  String get fri => 'Пт';

  @override
  String get sat => 'Сб';

  @override
  String get sun => 'Вс';

  @override
  String streakDays(int count) {
    return 'Серия $count дней';
  }

  @override
  String get keepItUp => 'Так держать!';

  @override
  String get startReading => 'Начните читать сегодня!';

  @override
  String get expandYourLibrary => 'Расширьте свою библиотеку';

  @override
  String get tips => 'Советы';

  @override
  String get tipSearchOnline =>
      'Ищите онлайн, чтобы найти книги с обложками и деталями автоматически';

  @override
  String get tipBarcode => 'Отсканируйте штрих-код книги для быстрого ввода';

  @override
  String get tipManual =>
      'Используйте ручной ввод для книг, не найденных онлайн';

  @override
  String get notifications => 'Уведомления';

  @override
  String get noNotifications => 'Нет уведомлений';

  @override
  String get noNotificationsDescription =>
      'Вы в курсе всего! Проверьте позже для обновлений.';

  @override
  String get showMore => 'Показать больше';

  @override
  String get showLess => 'Показать меньше';

  @override
  String get noAds => 'Без Рекламы';

  @override
  String get noAdsDesc => 'Наслаждайтесь чтением без прерываний';

  @override
  String get unlimitedBooks => 'Неограниченные Книги';

  @override
  String get unlimitedBooksDesc => 'Добавляйте сколько угодно книг';

  @override
  String get advancedStatsDesc => 'Детальная аналитика и графики';

  @override
  String get cloudBackup => 'Облачное Резервирование';

  @override
  String get cloudBackupDesc => 'Храните данные в безопасности и синхронизации';

  @override
  String get pdfExport => 'Экспорт PDF';

  @override
  String get pdfExportDesc => 'Экспортируйте список книг в PDF';

  @override
  String get customThemes => 'Пользовательские Темы';

  @override
  String get customThemesDesc => 'Персонализируйте опыт чтения';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get yearly => 'Yearly';

  @override
  String get year => 'год';

  @override
  String get subscribe => 'Подписаться Сейчас';

  @override
  String get cancelAnytime => 'Отмена в любое время';

  @override
  String get noPurchasesToRestore => 'Нет покупок для восстановления';

  @override
  String get welcomeToPremium =>
      'Добро пожаловать в Premium! Наслаждайтесь всеми функциями.';

  @override
  String get continueText => 'Продолжить';

  @override
  String get close => 'Закрыть';

  @override
  String get yearlyPrice => '\$15.99/год';

  @override
  String get onboardingPremiumTitle => 'Раскройте Весь Потенциал';

  @override
  String get onboardingPremiumSubtitle =>
      'Получите максимум от вашего читательского пути';

  @override
  String get maybeLater => 'Может Позже';

  @override
  String get sortBy => 'Сортировать по';

  @override
  String get recentlyAddedSort => 'Недавно добавленные';

  @override
  String get bookTitleSort => 'Название книги';

  @override
  String get authorNameSort => 'Имя автора';

  @override
  String booksCount(int count) {
    return '$count книг';
  }

  @override
  String get congratsGoalReached => 'Поздравляем! Вы достигли цели!';

  @override
  String get readingStreak => 'Серия Чтения';

  @override
  String get currentStreak => 'Текущая Серия';

  @override
  String get longestStreak => 'Самая Длинная Серия';

  @override
  String get thisWeek => 'Эта Неделя';

  @override
  String get monthlyReading => 'Ежемесячное Чтение';

  @override
  String get detailedStats => 'Подробная Статистика';

  @override
  String get totalBooks => 'Всего Книг';

  @override
  String get totalPages => 'Всего Страниц';

  @override
  String get avgPagesPerBook => 'Ср. Страниц/Книга';

  @override
  String get avgDaysPerBook => 'Ср. Дней/Книга';

  @override
  String get mostReadGenre => 'Самый Читаемый Жанр';

  @override
  String get mostReadAuthor => 'Самый Читаемый Автор';

  @override
  String get completionRate => 'Процент Завершения';

  @override
  String get pagesRead => 'Прочитано Страниц';

  @override
  String percentCompleted(int percent) {
    return '$percent% завершено';
  }

  @override
  String get removeCoverPhoto => 'Удалить Обложку';

  @override
  String get notificationTitle => 'Уведомление';

  @override
  String get markAsReadNotification => 'Отметить как прочитанное';

  @override
  String get deleteNotification => 'Удалить';

  @override
  String get colorTheme => 'Цветовая Тема';

  @override
  String lastBackup(String date) {
    return 'Последняя копия: $date';
  }

  @override
  String get noBackupYet => 'Резервной копии пока нет';

  @override
  String get backupNow => 'Создать копию';

  @override
  String get backupSubtitle => 'Сохраните книги в облако';

  @override
  String get restoreNow => 'Восстановить';

  @override
  String get restoreSubtitle => 'Восстановить копию из облака';

  @override
  String booksBackedUp(int count) {
    return '$count книг успешно сохранено';
  }

  @override
  String get backupFailed => 'Ошибка резервного копирования';

  @override
  String get restoreConfirmTitle => 'Восстановить Копию';

  @override
  String get restoreConfirmMessage =>
      'Копия из облака будет восстановлена. Ваши существующие книги будут сохранены, книги из копии будут добавлены. Продолжить?';

  @override
  String booksRestored(int count) {
    return '$count книг успешно восстановлено';
  }

  @override
  String get shareAppMessage =>
      'Попробуйте приложение Книги Этого Года! Отслеживайте цели чтения и управляйте коллекцией. 📚\n\nhttps://play.google.com/store/apps/details?id=com.example.booksthisyear';

  @override
  String get shareAppSubject => 'Книги Этого Года';

  @override
  String get feedbackEmailSubject => 'Книги Этого Года - Отзыв';

  @override
  String get feedbackEmailBody => 'Здравствуйте,\n\n';

  @override
  String get statsLoading => 'Загрузка статистики...';

  @override
  String get statsError => 'Не удалось загрузить статистику';

  @override
  String get startReadingToday => 'Начните читать сегодня и создайте серию!';

  @override
  String get booksLabel => 'Книги';

  @override
  String get addFavoritesHint =>
      'Добавьте любимые книги в избранное\nи легко находите их';

  @override
  String get tapHeartHint => 'Нажмите на сердечко на карточке книги';

  @override
  String get noCurrentlyReading => 'Вы сейчас не читаете ни одной книги';

  @override
  String get selectBookToRead => 'Выберите книгу и начните читать';

  @override
  String get selectBook => 'Выбрать Книгу →';

  @override
  String get tryDifferentKeywords =>
      'Попробуйте другие ключевые слова\nили добавьте новую книгу';

  @override
  String booksPerMonthGreat(String count) {
    return 'Вы читаете $count книг в месяц - отличный темп!';
  }

  @override
  String booksPerMonthSteady(String count) {
    return 'Вы читаете $count книг в месяц - стабильный прогресс.';
  }

  @override
  String totalBooksRead(int count) {
    return 'Вы прочитали $count книг в этом году. Каждая книга важна!';
  }

  @override
  String pagesReadInsight(int pages, int books) {
    return 'Вы прочитали $pages страниц - это $books средних книг!';
  }

  @override
  String pagesPerDayBookworm(int count) {
    return '$count страниц в день - книжный червь!';
  }

  @override
  String pagesPerDayAverage(int count) {
    return 'Вы читаете в среднем $count страниц в день.';
  }

  @override
  String get addBooksForStats =>
      'Добавьте книги для создания личной статистики!';

  @override
  String get everyBookIsAStep => 'Каждая книга - это шаг. Продолжайте!';

  @override
  String get addGenreHint =>
      'Добавьте жанры к книгам\nдля обогащения статистики';

  @override
  String get halfwayThere => '📚 Вы прошли половину! Продолжайте!';

  @override
  String get everyBookNewWorld =>
      '✨ Каждая книга - новый мир. Продолжайте читать!';

  @override
  String get firstStepImportant => '📖 Первый шаг самый важный. Начните!';

  @override
  String goalBooksCount(int count) {
    return ' / $count книг';
  }

  @override
  String tooltipBooks(int count) {
    return '$count книг';
  }

  @override
  String daysCount(int count) {
    return '$count дней';
  }

  @override
  String get readingStreakLabel => 'Серия чтения';

  @override
  String get streakDaysLabel => 'Дней Серии';

  @override
  String streakDaysFire(int count) {
    return '$count дней серии! 🔥';
  }

  @override
  String keepStreakAlive(int count) {
    return 'Сохрани свою серию в $count дней!';
  }

  @override
  String get didntReadToday => 'Вы сегодня не читали, не потеряйте серию!';

  @override
  String greatStreak(int count) {
    return '🔥 $count дней серии! Вы молодец!';
  }

  @override
  String get goalCompleted => '🎉 Вы достигли годовой цели! Установить новую?';

  @override
  String get monthJan => 'Я';

  @override
  String get monthFeb => 'Ф';

  @override
  String get monthMar => 'М';

  @override
  String get monthApr => 'А';

  @override
  String get monthMay => 'М';

  @override
  String get monthJun => 'И';

  @override
  String get monthJul => 'И';

  @override
  String get monthAug => 'А';

  @override
  String get monthSep => 'С';

  @override
  String get monthOct => 'О';

  @override
  String get monthNov => 'Н';

  @override
  String get monthDec => 'Д';

  @override
  String get dayMon => 'Пн';

  @override
  String get dayTue => 'Вт';

  @override
  String get dayWed => 'Ср';

  @override
  String get dayThu => 'Чт';

  @override
  String get dayFri => 'Пт';

  @override
  String get daySat => 'Сб';

  @override
  String get daySun => 'Вс';

  @override
  String get viewOnboarding => 'Посмотреть Учебник';

  @override
  String get tutorial => 'Учебник';

  @override
  String get onboardingWelcomeTitle =>
      'Ваше Читательское Путешествие\nНачинается Здесь';

  @override
  String get onboardingWelcomeSubtitle =>
      'Отслеживайте книги,\nделайте заметки и достигайте целей';

  @override
  String get onboardingTrackTitle => 'Отслеживайте Всё';

  @override
  String get onboardingTrackFeature1 => 'Прочитанные и желаемые книги';

  @override
  String get onboardingTrackFeature2 => 'Заметки и цитаты';

  @override
  String get onboardingTrackFeature3 => 'Детальная статистика';

  @override
  String get onboardingTrackFeature4 => 'Ежедневная серия чтения';

  @override
  String get onboardingGoalTitle => 'Установите Годовую Цель';

  @override
  String get onboardingGoalSubtitle =>
      'Сколько книг вы хотите прочитать в этом году?';

  @override
  String get goalPerMonth1 => '1 в месяц';

  @override
  String get goalPerMonth2 => '2 в месяц';

  @override
  String get goalPerMonth3 => '3 в месяц';

  @override
  String get goalPerWeek1 => '1 в неделю';

  @override
  String get encouragement12 => 'Отличное начало! Главное - постоянство.';

  @override
  String get encouragement24 => 'Хорошая цель! Полкниги в неделю.';

  @override
  String get encouragement36 => 'Амбициозно! Книга каждые 10 дней.';

  @override
  String get encouragement52 => 'Книжный червь! Книга в неделю.';

  @override
  String get continueReading => 'Продолжить Чтение';

  @override
  String continueReadingMessage(String title) {
    return 'Не забудьте продолжить читать \"$title\"!';
  }

  @override
  String get congratulations => 'Поздравляем! 🎉';

  @override
  String booksFinishedThisYear(int count) {
    return 'Вы закончили $count книг в этом году!';
  }

  @override
  String get readingSuggestion => 'Рекомендация для Чтения';

  @override
  String booksWaitingInList(int count) {
    return '$count книг ждут в вашем списке. Как насчёт начать новую?';
  }

  @override
  String minutesAgo(int count) {
    return '$count минут назад';
  }

  @override
  String hoursAgo(int count) {
    return '$count часов назад';
  }

  @override
  String daysAgo(int count) {
    return '$count дней назад';
  }
}
