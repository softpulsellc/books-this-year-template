// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => '今年读书';

  @override
  String get home => '首页';

  @override
  String get library => '书库';

  @override
  String get stats => '统计';

  @override
  String get settings => '设置';

  @override
  String get booksThisYear => '今年读书';

  @override
  String get booksFinished => '已完成书籍';

  @override
  String get yearlyGoal => '阅读目标 (年度)';

  @override
  String booksRemaining(int count) {
    return '还剩 $count 本书';
  }

  @override
  String get goalReached => '目标达成！🎉';

  @override
  String get quickAdd => '快速添加';

  @override
  String get addBook => '添加书籍';

  @override
  String get editBook => '编辑书籍';

  @override
  String get bookTitle => '书名';

  @override
  String get author => '作者';

  @override
  String get status => '状态';

  @override
  String get toRead => '待读';

  @override
  String get reading => '在读';

  @override
  String get finished => '已完成';

  @override
  String get abandoned => '已放弃';

  @override
  String get startDate => '开始日期';

  @override
  String get finishDate => '完成日期';

  @override
  String get tags => '标签';

  @override
  String get tagsHint => '小说、科幻、经典';

  @override
  String get genre => '类型';

  @override
  String get selectGenre => '选择类型';

  @override
  String get fiction => '小说';

  @override
  String get nonFiction => '非小说';

  @override
  String get mystery => '悬疑';

  @override
  String get thriller => '惊悚';

  @override
  String get romance => '言情';

  @override
  String get scienceFiction => '科幻';

  @override
  String get fantasy => '奇幻';

  @override
  String get biography => '传记';

  @override
  String get history => '历史';

  @override
  String get selfHelp => '自助';

  @override
  String get business => '商业';

  @override
  String get philosophy => '哲学';

  @override
  String get poetry => '诗歌';

  @override
  String get other => '其他';

  @override
  String get addBookImage => '添加书籍图片';

  @override
  String get takePhoto => '拍照';

  @override
  String get chooseFromGallery => '从相册选择';

  @override
  String get removeImage => '删除图片';

  @override
  String get currentlyReading => '正在阅读';

  @override
  String get notes => '笔记';

  @override
  String get addNote => '添加笔记';

  @override
  String get save => '保存';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get search => '搜索';

  @override
  String get filter => '筛选';

  @override
  String get all => '全部';

  @override
  String get noBooks => '还没有书籍';

  @override
  String get noBooksDescription => '开始追踪您的阅读之旅';

  @override
  String get recentlyAdded => '最近添加';

  @override
  String get toReadList => '待读列表';

  @override
  String get favorites => '我的收藏';

  @override
  String get totalFinished => '总完成数';

  @override
  String get finishedThisMonth => '本月';

  @override
  String get topAuthor => '最多作者';

  @override
  String get averageTime => '平均时间';

  @override
  String days(int count) {
    return '$count 天';
  }

  @override
  String get advancedStats => '高级统计';

  @override
  String get monthlyBreakdown => '月度分布';

  @override
  String get tagDistribution => '标签分布';

  @override
  String get genreDistribution => '类型分布';

  @override
  String get last30Days => '最近30天';

  @override
  String get premiumRequired => '需要高级版';

  @override
  String get premiumFeature => '此功能仅限高级会员使用';

  @override
  String get unlockPremium => '使用高级版解锁';

  @override
  String get getPremium => '获取高级版';

  @override
  String get yearlySubscription => '年度订阅';

  @override
  String get lifetimePurchase => '终身购买';

  @override
  String get bestValue => '最佳价值';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get purchaseSuccess => '购买成功！';

  @override
  String get purchaseFailed => '购买失败';

  @override
  String get purchaseCancelled => '购买已取消';

  @override
  String get restoreSuccess => '备份已恢复';

  @override
  String get restoreFailed => '恢复失败';

  @override
  String get export => '导出';

  @override
  String get exportCSV => '导出CSV';

  @override
  String get exportPDF => '导出PDF';

  @override
  String get backup => '备份';

  @override
  String get restore => '恢复';

  @override
  String get createBackup => '创建备份';

  @override
  String get restoreBackup => '恢复备份';

  @override
  String get backupSuccess => '备份已创建';

  @override
  String get theme => '主题';

  @override
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get language => '语言';

  @override
  String get about => '关于';

  @override
  String get privacy => '隐私政策';

  @override
  String get terms => '服务条款';

  @override
  String get version => '版本';

  @override
  String get setGoal => '设置目标';

  @override
  String get editGoal => '编辑目标';

  @override
  String get enterGoal => '输入您的年度目标';

  @override
  String get confirmDelete => '删除这本书？';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get required => '必填';

  @override
  String get optional => '可选';

  @override
  String get addFinishDate => '添加完成日期？';

  @override
  String get addFinishDateDescription => '这本书标记为已完成但没有完成日期';

  @override
  String get searchBookOnline => '在线搜索书籍';

  @override
  String get searchOnline => '在线搜索';

  @override
  String get manualEntry => '手动输入';

  @override
  String get scanBarcode => '扫描条形码';

  @override
  String get scanBarcodeHint => '扫描书籍背面的条形码';

  @override
  String get purchaseLog => '购买记录';

  @override
  String get lendingInfo => '借阅信息';

  @override
  String get purchaseDate => '购买日期';

  @override
  String get platform => '平台';

  @override
  String get price => '价格';

  @override
  String get borrowedDate => '借阅日期';

  @override
  String get dueDate => '归还日期';

  @override
  String get lender => '出借人';

  @override
  String get notesOptional => '笔记（可选）';

  @override
  String get isbn => 'ISBN';

  @override
  String get pageCount => '页数';

  @override
  String get publishedDate => '出版日期';

  @override
  String get description => '描述';

  @override
  String get publisher => '出版社';

  @override
  String get addToFavorites => '添加到收藏';

  @override
  String get removeFromFavorites => '从收藏中移除';

  @override
  String get noFavorites => '还没有收藏的书籍';

  @override
  String get camera => '相机';

  @override
  String get gallery => '相册';

  @override
  String get selectDate => '选择日期';

  @override
  String get today => '今天';

  @override
  String get autoDateEnabled => '已设置自动日期';

  @override
  String get currentPage => '当前页';

  @override
  String get readingProgress => '阅读进度';

  @override
  String get daysReading => '阅读天数';

  @override
  String get addPhoto => '添加照片';

  @override
  String get takePhotoNote => '为笔记拍照';

  @override
  String get choosePhotoNote => '为笔记选择照片';

  @override
  String get noResultsFound => '未找到书籍';

  @override
  String get pages => '页';

  @override
  String get onboarding1Title => '追踪您的阅读之旅';

  @override
  String get onboarding1Description => '记录您全年阅读的所有书籍。设定目标并监控您的进度。';

  @override
  String get onboarding2Title => '整理您的图书馆';

  @override
  String get onboarding2Description => '按状态分类书籍，添加标签，创建您的个人阅读列表。';

  @override
  String get onboarding3Title => '做笔记并追踪进度';

  @override
  String get onboarding3Description => '添加带照片的笔记，追踪您的阅读进度，查看详细统计数据。';

  @override
  String get onboarding4Title => '解锁高级功能';

  @override
  String get onboarding4Description => '获取高级统计数据、无限书籍访问权限，并导出您的阅读数据。';

  @override
  String get getStarted => '开始使用';

  @override
  String get next => '下一步';

  @override
  String get skip => '跳过';

  @override
  String get bookDetails => '书籍详情';

  @override
  String get searchMillionsOfBooks => '在线搜索数百万本书';

  @override
  String get unknownAuthor => '未知作者';

  @override
  String get editPurchaseInfo => '编辑购买信息';

  @override
  String get editLendingInfo => '编辑借阅信息';

  @override
  String get photoNote => '照片笔记';

  @override
  String get tapHeartToAddFavorites => '点击任何书籍上的心形图标将其添加到收藏';

  @override
  String get textNote => '文字笔记';

  @override
  String get noToReadBooks => '您的待读列表中还没有书籍';

  @override
  String get howToAddBook => '您想如何添加书籍？';

  @override
  String get searchOnlineDescription => '在线搜索数百万本书';

  @override
  String get manualEntryDescription => '手动输入书籍详情';

  @override
  String get bookAddedSuccessfully => '书籍添加成功！';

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
  String get markAsRead => '标记为已读';

  @override
  String get selectFinishDate => '选择完成日期';

  @override
  String get updatePage => '更新页码';

  @override
  String get pageProgress => '页面进度';

  @override
  String get readingGoal => '阅读目标';

  @override
  String get appearance => '外观';

  @override
  String get data => '数据';

  @override
  String get aboutApp => '关于';

  @override
  String get upgradeToPremium => '升级到高级版';

  @override
  String get unlockAllFeatures => '解锁所有功能';

  @override
  String get exportData => '导出数据';

  @override
  String get exportDataSubtitle => '导出为CSV或PDF';

  @override
  String get backupData => '备份';

  @override
  String get backupDataSubtitle => '备份您的数据';

  @override
  String get rateApp => '评价应用';

  @override
  String get shareWithFriends => '与朋友分享';

  @override
  String get feedback => '反馈';

  @override
  String get couldNotOpenStore => '无法打开商店';

  @override
  String get couldNotOpenEmail => '无法打开邮件应用';

  @override
  String get csvCreated => 'CSV文件已创建';

  @override
  String get pdfCreated => 'PDF文件已创建';

  @override
  String get exportError => '导出错误';

  @override
  String get pdfError => 'PDF创建错误';

  @override
  String get settingsLoadError => '无法加载设置';

  @override
  String get excelCompatible => 'Excel兼容';

  @override
  String get printableReport => '可打印报告';

  @override
  String get books => '本书';

  @override
  String get inYourFavorites => '在您的收藏中';

  @override
  String get goodMorning => '早上好';

  @override
  String get goodAfternoon => '下午好';

  @override
  String get goodEvening => '晚上好';

  @override
  String get updatePageTitle => '更新页码';

  @override
  String get coverPhoto => '封面图片';

  @override
  String get removeCover => '删除封面';

  @override
  String get completed => '已完成';

  @override
  String get seeAll => '查看全部';

  @override
  String get dailyStreak => '每日连续';

  @override
  String get mon => '周一';

  @override
  String get tue => '周二';

  @override
  String get wed => '周三';

  @override
  String get thu => '周四';

  @override
  String get fri => '周五';

  @override
  String get sat => '周六';

  @override
  String get sun => '周日';

  @override
  String streakDays(int count) {
    return '连续$count天';
  }

  @override
  String get keepItUp => '继续加油！';

  @override
  String get startReading => '今天开始阅读！';

  @override
  String get expandYourLibrary => '扩展你的图书馆';

  @override
  String get tips => '提示';

  @override
  String get tipSearchOnline => '在线搜索以自动查找带有封面和详细信息的书籍';

  @override
  String get tipBarcode => '扫描书籍条形码以快速录入';

  @override
  String get tipManual => '对于在线找不到的书籍使用手动录入';

  @override
  String get notifications => '通知';

  @override
  String get noNotifications => '没有通知';

  @override
  String get noNotificationsDescription => '您已了解最新动态！稍后再来查看更新。';

  @override
  String get showMore => '显示更多';

  @override
  String get showLess => '显示更少';

  @override
  String get noAds => '无广告体验';

  @override
  String get noAdsDesc => '享受无干扰的阅读';

  @override
  String get unlimitedBooks => '无限书籍';

  @override
  String get unlimitedBooksDesc => '添加任意数量的书籍';

  @override
  String get advancedStatsDesc => '详细分析和图表';

  @override
  String get cloudBackup => '云备份';

  @override
  String get cloudBackupDesc => '保持数据安全同步';

  @override
  String get pdfExport => 'PDF导出';

  @override
  String get pdfExportDesc => '将书单导出为PDF';

  @override
  String get customThemes => '自定义主题';

  @override
  String get customThemesDesc => '个性化您的阅读体验';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get yearly => 'Yearly';

  @override
  String get year => '年';

  @override
  String get subscribe => '立即订阅';

  @override
  String get cancelAnytime => '随时取消';

  @override
  String get noPurchasesToRestore => '没有可恢复的购买';

  @override
  String get welcomeToPremium => '欢迎加入Premium！享受所有功能。';

  @override
  String get continueText => '继续';

  @override
  String get close => '关闭';

  @override
  String get yearlyPrice => '\$15.99/年';

  @override
  String get onboardingPremiumTitle => '释放全部潜力';

  @override
  String get onboardingPremiumSubtitle => '充分利用您的阅读之旅';

  @override
  String get maybeLater => '以后再说';

  @override
  String get sortBy => '排序方式';

  @override
  String get recentlyAddedSort => '最近添加';

  @override
  String get bookTitleSort => '书名';

  @override
  String get authorNameSort => '作者名';

  @override
  String booksCount(int count) {
    return '$count 本书';
  }

  @override
  String get congratsGoalReached => '恭喜！您已达成目标！';

  @override
  String get readingStreak => '阅读连续';

  @override
  String get currentStreak => '当前连续';

  @override
  String get longestStreak => '最长连续';

  @override
  String get thisWeek => '本周';

  @override
  String get monthlyReading => '月度阅读';

  @override
  String get detailedStats => '详细统计';

  @override
  String get totalBooks => '总书数';

  @override
  String get totalPages => '总页数';

  @override
  String get avgPagesPerBook => '平均页数/书';

  @override
  String get avgDaysPerBook => '平均天数/书';

  @override
  String get mostReadGenre => '最常读类型';

  @override
  String get mostReadAuthor => '最常读作者';

  @override
  String get completionRate => '完成率';

  @override
  String get pagesRead => '已读页数';

  @override
  String percentCompleted(int percent) {
    return '$percent% 已完成';
  }

  @override
  String get removeCoverPhoto => '移除封面';

  @override
  String get notificationTitle => '通知';

  @override
  String get markAsReadNotification => '标记为已读';

  @override
  String get deleteNotification => '删除';

  @override
  String get colorTheme => '颜色主题';

  @override
  String lastBackup(String date) {
    return '上次备份: $date';
  }

  @override
  String get noBackupYet => '尚未备份';

  @override
  String get backupNow => '备份';

  @override
  String get backupSubtitle => '将书籍备份到云端';

  @override
  String get restoreNow => '恢复';

  @override
  String get restoreSubtitle => '从云端恢复备份';

  @override
  String booksBackedUp(int count) {
    return '$count 本书已成功备份';
  }

  @override
  String get backupFailed => '备份失败';

  @override
  String get restoreConfirmTitle => '恢复备份';

  @override
  String get restoreConfirmMessage => '将从云端恢复备份。您现有的书籍将被保留，备份中的书籍将被添加。是否继续？';

  @override
  String booksRestored(int count) {
    return '$count 本书已成功恢复';
  }

  @override
  String get shareAppMessage =>
      '试试今年读书应用！追踪阅读目标并管理书籍收藏。📚\n\nhttps://play.google.com/store/apps/details?id=com.example.booksthisyear';

  @override
  String get shareAppSubject => '今年读书';

  @override
  String get feedbackEmailSubject => '今年读书 - 反馈';

  @override
  String get feedbackEmailBody => '您好，\n\n';

  @override
  String get statsLoading => '正在加载统计...';

  @override
  String get statsError => '无法加载统计';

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
