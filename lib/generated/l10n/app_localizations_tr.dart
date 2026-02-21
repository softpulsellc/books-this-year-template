// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Bu Yıl Okuduklarım';

  @override
  String get home => 'Ana Sayfa';

  @override
  String get library => 'Kütüphane';

  @override
  String get stats => 'İstatistikler';

  @override
  String get settings => 'Ayarlar';

  @override
  String get booksThisYear => 'Bu Yıl Okuduklarım';

  @override
  String get booksFinished => 'Bitirilen Kitaplar';

  @override
  String get yearlyGoal => 'Okuma Hedefi (Yıllık)';

  @override
  String booksRemaining(int count) {
    return '$count kitap kaldı';
  }

  @override
  String get goalReached => 'Hedefe ulaşıldı! 🎉';

  @override
  String get quickAdd => 'Hızlı Ekle';

  @override
  String get addBook => 'Kitap Ekle';

  @override
  String get editBook => 'Kitabı Düzenle';

  @override
  String get bookTitle => 'Kitap Adı';

  @override
  String get author => 'Yazar';

  @override
  String get status => 'Durum';

  @override
  String get toRead => 'Okunacak';

  @override
  String get reading => 'Okunuyor';

  @override
  String get finished => 'Bitti';

  @override
  String get abandoned => 'Vazgeçti';

  @override
  String get startDate => 'Başlangıç Tarihi';

  @override
  String get finishDate => 'Bitiş Tarihi';

  @override
  String get tags => 'Etiketler';

  @override
  String get tagsHint => 'Kurgu, Bilim Kurgu, Klasik';

  @override
  String get genre => 'Tür';

  @override
  String get selectGenre => 'Tür Seçin';

  @override
  String get fiction => 'Kurgu';

  @override
  String get nonFiction => 'Kurgu Dışı';

  @override
  String get mystery => 'Gizem';

  @override
  String get thriller => 'Gerilim';

  @override
  String get romance => 'Romantik';

  @override
  String get scienceFiction => 'Bilim Kurgu';

  @override
  String get fantasy => 'Fantastik';

  @override
  String get biography => 'Biyografi';

  @override
  String get history => 'Tarih';

  @override
  String get selfHelp => 'Kişisel Gelişim';

  @override
  String get business => 'İş';

  @override
  String get philosophy => 'Felsefe';

  @override
  String get poetry => 'Şiir';

  @override
  String get other => 'Diğer';

  @override
  String get addBookImage => 'Kitap Görseli Ekle';

  @override
  String get takePhoto => 'Fotoğraf Çek';

  @override
  String get chooseFromGallery => 'Galeriden Seç';

  @override
  String get removeImage => 'Görseli Kaldır';

  @override
  String get currentlyReading => 'Şu Anda Okunanlar';

  @override
  String get notes => 'Notlar';

  @override
  String get addNote => 'Not Ekle';

  @override
  String get save => 'Kaydet';

  @override
  String get cancel => 'İptal';

  @override
  String get delete => 'Sil';

  @override
  String get search => 'Ara';

  @override
  String get filter => 'Filtrele';

  @override
  String get all => 'Tümü';

  @override
  String get noBooks => 'Henüz kitap yok';

  @override
  String get noBooksDescription => 'Okuma yolculuğunuzu takip etmeye başlayın';

  @override
  String get recentlyAdded => 'Son Eklenenler';

  @override
  String get toReadList => 'Daha Sonra Okunacaklar';

  @override
  String get favorites => 'Favorilerim';

  @override
  String get totalFinished => 'Toplam Bitirilen';

  @override
  String get finishedThisMonth => 'Bu Ay';

  @override
  String get topAuthor => 'En Çok Okunan Yazar';

  @override
  String get averageTime => 'Ortalama Süre';

  @override
  String days(int count) {
    return '$count gün';
  }

  @override
  String get advancedStats => 'Gelişmiş İstatistikler';

  @override
  String get monthlyBreakdown => 'Aylık Dağılım';

  @override
  String get tagDistribution => 'Etiket Dağılımı';

  @override
  String get genreDistribution => 'Tür Dağılımı';

  @override
  String get last30Days => 'Son 30 Gün';

  @override
  String get premiumRequired => 'Premium Gerekli';

  @override
  String get premiumFeature => 'Bu özellik premium üyeler içindir';

  @override
  String get unlockPremium => 'Premium ile Aç';

  @override
  String get getPremium => 'Premium Al';

  @override
  String get yearlySubscription => 'Yıllık Abonelik';

  @override
  String get lifetimePurchase => 'Ömür Boyu';

  @override
  String get bestValue => 'En İyi Değer';

  @override
  String get restorePurchases => 'Satın Alımları Geri Yükle';

  @override
  String get purchaseSuccess => 'Satın alma başarılı!';

  @override
  String get purchaseFailed => 'Satın alma başarısız';

  @override
  String get purchaseCancelled => 'Satın alma iptal edildi';

  @override
  String get restoreSuccess => 'Yedek geri yüklendi';

  @override
  String get restoreFailed => 'Geri yükleme başarısız';

  @override
  String get export => 'Dışa Aktar';

  @override
  String get exportCSV => 'CSV Olarak Dışa Aktar';

  @override
  String get exportPDF => 'PDF Olarak Dışa Aktar';

  @override
  String get backup => 'Yedekle';

  @override
  String get restore => 'Geri Yükle';

  @override
  String get createBackup => 'Yedek Oluştur';

  @override
  String get restoreBackup => 'Yedeği Geri Yükle';

  @override
  String get backupSuccess => 'Yedek oluşturuldu';

  @override
  String get theme => 'Tema';

  @override
  String get light => 'Açık';

  @override
  String get dark => 'Koyu';

  @override
  String get language => 'Dil';

  @override
  String get about => 'Hakkında';

  @override
  String get privacy => 'Gizlilik Politikası';

  @override
  String get terms => 'Kullanım Şartları';

  @override
  String get version => 'Sürüm';

  @override
  String get setGoal => 'Hedef Belirle';

  @override
  String get editGoal => 'Hedefi Düzenle';

  @override
  String get enterGoal => 'Yıllık hedefinizi girin';

  @override
  String get confirmDelete => 'Bu kitabı silmek istediğinize emin misiniz?';

  @override
  String get yes => 'Evet';

  @override
  String get no => 'Hayır';

  @override
  String get required => 'Zorunlu';

  @override
  String get optional => 'Opsiyonel';

  @override
  String get addFinishDate => 'Bitiş tarihi eklensin mi?';

  @override
  String get addFinishDateDescription =>
      'Bu kitap bitmiş olarak işaretli ancak bitiş tarihi yok';

  @override
  String get searchBookOnline => 'Kitabı Çevrimiçi Ara';

  @override
  String get searchOnline => 'Çevrimiçi Ara';

  @override
  String get manualEntry => 'Manuel Giriş';

  @override
  String get scanBarcode => 'Barkod Tara';

  @override
  String get scanBarcodeHint => 'Kitabın arkasındaki barkodu taratın';

  @override
  String get purchaseLog => 'Satın Alma Günlüğü';

  @override
  String get lendingInfo => 'Ödünç Bilgisi';

  @override
  String get purchaseDate => 'Satın Alma Tarihi';

  @override
  String get platform => 'Platform';

  @override
  String get price => 'Fiyat';

  @override
  String get borrowedDate => 'Ödünç Alınma Tarihi';

  @override
  String get dueDate => 'İade Tarihi';

  @override
  String get lender => 'Ödünç Veren';

  @override
  String get notesOptional => 'Notlar (Opsiyonel)';

  @override
  String get isbn => 'ISBN';

  @override
  String get pageCount => 'Sayfa Sayısı';

  @override
  String get publishedDate => 'Yayın Tarihi';

  @override
  String get description => 'Açıklama';

  @override
  String get publisher => 'Yayınevi';

  @override
  String get addToFavorites => 'Favorilere Ekle';

  @override
  String get removeFromFavorites => 'Favorilerden Çıkar';

  @override
  String get noFavorites => 'Henüz favori kitabınız yok';

  @override
  String get camera => 'Kamera';

  @override
  String get gallery => 'Galeri';

  @override
  String get selectDate => 'Tarih Seç';

  @override
  String get today => 'Bugün';

  @override
  String get autoDateEnabled => 'Otomatik tarih ayarlandı';

  @override
  String get currentPage => 'Mevcut Sayfa';

  @override
  String get readingProgress => 'Okuma İlerlemesi';

  @override
  String get daysReading => 'Okuma günleri';

  @override
  String get addPhoto => 'Fotoğraf Ekle';

  @override
  String get takePhotoNote => 'Not için Fotoğraf Çek';

  @override
  String get choosePhotoNote => 'Not için Fotoğraf Seç';

  @override
  String get noResultsFound => 'Kitap bulunamadı';

  @override
  String get pages => 'sayfa';

  @override
  String get onboarding1Title => 'Okuma Yolculuğunuzu Takip Edin';

  @override
  String get onboarding1Description =>
      'Yıl boyunca okuduğunuz tüm kitapları takip edin. Hedefler belirleyin ve ilerlemenizi izleyin.';

  @override
  String get onboarding2Title => 'Kütüphanenizi Düzenleyin';

  @override
  String get onboarding2Description =>
      'Kitapları duruma göre kategorize edin, etiketler ekleyin ve kişisel okuma listenizi oluşturun.';

  @override
  String get onboarding3Title => 'Not Alın ve İlerlemeyi Takip Edin';

  @override
  String get onboarding3Description =>
      'Fotoğraflı notlar ekleyin, okuma ilerlemenizi takip edin ve detaylı istatistikleri görün.';

  @override
  String get onboarding4Title => 'Premium Özelliklerin Kilidini Açın';

  @override
  String get onboarding4Description =>
      'Gelişmiş istatistiklere, sınırsız kitaplara ve okuma verilerinizi dışa aktarma özelliğine erişin.';

  @override
  String get getStarted => 'Başlayın';

  @override
  String get next => 'İleri';

  @override
  String get skip => 'Atla';

  @override
  String get bookDetails => 'Kitap Detayları';

  @override
  String get searchMillionsOfBooks => 'Milyonlarca kitabı çevrimiçi arayın';

  @override
  String get unknownAuthor => 'Bilinmeyen Yazar';

  @override
  String get editPurchaseInfo => 'Satın Alma Bilgisini Düzenle';

  @override
  String get editLendingInfo => 'Ödünç Bilgisini Düzenle';

  @override
  String get photoNote => 'Fotoğraf notu';

  @override
  String get tapHeartToAddFavorites =>
      'Favorilere eklemek için herhangi bir kitaptaki kalp simgesine dokunun';

  @override
  String get textNote => 'Metin notu';

  @override
  String get noToReadBooks => 'Henüz okunacak kitap yok';

  @override
  String get howToAddBook => 'Nasıl kitap eklemek istersiniz?';

  @override
  String get searchOnlineDescription => 'Milyonlarca kitabı çevrimiçi arayın';

  @override
  String get manualEntryDescription => 'Kitap detaylarını manuel olarak girin';

  @override
  String get bookAddedSuccessfully => 'Kitap başarıyla eklendi!';

  @override
  String get bookStatusUpdated => 'Kitap durumu güncellendi!';

  @override
  String get bookAlreadyExists => 'Kitap Zaten Mevcut';

  @override
  String bookAlreadyExistsMessage(
      String title, String currentStatus, String newStatus) {
    return '\"$title\" kitabı zaten kütüphanenizde \"$currentStatus\" olarak kayıtlı. \"$newStatus\" olarak değiştirmek ister misiniz?';
  }

  @override
  String get changeStatus => 'Durumu Değiştir';

  @override
  String get markAsRead => 'Okundu Olarak İşaretle';

  @override
  String get selectFinishDate => 'Bitiş Tarihi Seç';

  @override
  String get updatePage => 'Sayfa Güncelle';

  @override
  String get pageProgress => 'Sayfa İlerlemesi';

  @override
  String get readingGoal => 'Okuma Hedefi';

  @override
  String get appearance => 'Görünüm';

  @override
  String get data => 'Veri';

  @override
  String get aboutApp => 'Hakkında';

  @override
  String get upgradeToPremium => 'Premium\'a Yükselt';

  @override
  String get unlockAllFeatures => 'Tüm özelliklerin kilidini aç';

  @override
  String get exportData => 'Veriyi Dışa Aktar';

  @override
  String get exportDataSubtitle => 'CSV veya PDF olarak dışa aktar';

  @override
  String get backupData => 'Yedekleme';

  @override
  String get backupDataSubtitle => 'Verilerinizi yedekleyin';

  @override
  String get rateApp => 'Uygulamayı Değerlendir';

  @override
  String get shareWithFriends => 'Arkadaşlarınla Paylaş';

  @override
  String get feedback => 'Geri Bildirim';

  @override
  String get couldNotOpenStore => 'Mağaza açılamadı';

  @override
  String get couldNotOpenEmail => 'E-posta uygulaması açılamadı';

  @override
  String get csvCreated => 'CSV dosyası oluşturuldu';

  @override
  String get pdfCreated => 'PDF dosyası oluşturuldu';

  @override
  String get exportError => 'Dışa aktarma hatası';

  @override
  String get pdfError => 'PDF oluşturma hatası';

  @override
  String get settingsLoadError => 'Ayarlar yüklenemedi';

  @override
  String get excelCompatible => 'Excel ile uyumlu';

  @override
  String get printableReport => 'Yazdırılabilir rapor';

  @override
  String get books => 'kitap';

  @override
  String get inYourFavorites => 'favorilerinizde';

  @override
  String get goodMorning => 'Günaydın';

  @override
  String get goodAfternoon => 'İyi günler';

  @override
  String get goodEvening => 'İyi akşamlar';

  @override
  String get updatePageTitle => 'Sayfa Güncelle';

  @override
  String get coverPhoto => 'Kapak Fotoğrafı';

  @override
  String get removeCover => 'Kapağı Kaldır';

  @override
  String get completed => 'tamamlandı';

  @override
  String get seeAll => 'Tümünü Gör';

  @override
  String get dailyStreak => 'Günlük Seri';

  @override
  String get mon => 'Pzt';

  @override
  String get tue => 'Sal';

  @override
  String get wed => 'Çar';

  @override
  String get thu => 'Per';

  @override
  String get fri => 'Cum';

  @override
  String get sat => 'Cmt';

  @override
  String get sun => 'Paz';

  @override
  String streakDays(int count) {
    return '$count günlük seri';
  }

  @override
  String get keepItUp => 'Böyle devam et!';

  @override
  String get startReading => 'Bugün okumaya başla!';

  @override
  String get expandYourLibrary => 'Kütüphaneni genişlet';

  @override
  String get tips => 'İpuçları';

  @override
  String get tipSearchOnline =>
      'Kapak resmi ve detayları otomatik bulmak için çevrimiçi arama yapın';

  @override
  String get tipBarcode =>
      'Hızlı giriş için kitabın arkasındaki barkodu tarayın';

  @override
  String get tipManual =>
      'Çevrimiçi bulunamayan kitaplar için manuel giriş kullanın';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get noNotifications => 'Bildirim yok';

  @override
  String get noNotificationsDescription =>
      'Her şey güncel! Güncellemeler için daha sonra tekrar kontrol edin.';

  @override
  String get showMore => 'Daha fazla göster';

  @override
  String get showLess => 'Daha az göster';

  @override
  String get noAds => 'Reklamsız Deneyim';

  @override
  String get noAdsDesc => 'Kesintisiz okuma keyfinin tadını çıkarın';

  @override
  String get unlimitedBooks => 'Sınırsız Kitap';

  @override
  String get unlimitedBooksDesc => 'İstediğiniz kadar kitap ekleyin';

  @override
  String get advancedStatsDesc => 'Detaylı analiz ve grafikler';

  @override
  String get cloudBackup => 'Bulut Yedekleme';

  @override
  String get cloudBackupDesc => 'Verilerinizi güvende tutun';

  @override
  String get pdfExport => 'PDF Dışa Aktarma';

  @override
  String get pdfExportDesc => 'Kitap listenizi PDF olarak indirin';

  @override
  String get customThemes => 'Özel Temalar';

  @override
  String get customThemesDesc => 'Okuma deneyiminizi kişiselleştirin';

  @override
  String get weekly => 'Haftalık';

  @override
  String get monthly => 'Aylık';

  @override
  String get yearly => 'Yıllık';

  @override
  String get year => 'yıl';

  @override
  String get subscribe => 'Abone Ol';

  @override
  String get cancelAnytime => 'İstediğiniz zaman iptal edin';

  @override
  String get noPurchasesToRestore => 'Geri yüklenecek satın alma yok';

  @override
  String get welcomeToPremium =>
      'Premium\'a hoş geldiniz! Tüm özelliklerin keyfini çıkarın.';

  @override
  String get continueText => 'Devam';

  @override
  String get close => 'Kapat';

  @override
  String get yearlyPrice => '₺549,99/yıl';

  @override
  String get onboardingPremiumTitle => 'Tüm Potansiyelini Aç';

  @override
  String get onboardingPremiumSubtitle =>
      'Okuma yolculuğundan en iyi şekilde yararlanın';

  @override
  String get maybeLater => 'Belki Sonra';

  @override
  String get sortBy => 'Sıralama';

  @override
  String get recentlyAddedSort => 'Son eklenen';

  @override
  String get bookTitleSort => 'Kitap adı';

  @override
  String get authorNameSort => 'Yazar adı';

  @override
  String booksCount(int count) {
    return '$count kitap';
  }

  @override
  String get congratsGoalReached => '🎉 Tebrikler! Hedefinize ulaştınız!';

  @override
  String get readingStreak => 'Okuma Serisi';

  @override
  String get currentStreak => 'Mevcut Seri';

  @override
  String get longestStreak => 'En uzun';

  @override
  String get thisWeek => 'Bu Hafta';

  @override
  String get monthlyReading => 'Aylık Okuma';

  @override
  String get detailedStats => 'Detaylı İstatistikler';

  @override
  String get totalBooks => 'Toplam Kitap';

  @override
  String get totalPages => 'Toplam Sayfa';

  @override
  String get avgPagesPerBook => 'Ort. Sayfa/Kitap';

  @override
  String get avgDaysPerBook => 'Ort. Gün/Kitap';

  @override
  String get mostReadGenre => 'En Çok Okunan Tür';

  @override
  String get mostReadAuthor => 'En Çok Okunan Yazar';

  @override
  String get completionRate => 'Tamamlanma Oranı';

  @override
  String get pagesRead => 'Okunan Sayfa';

  @override
  String percentCompleted(int percent) {
    return '%$percent tamamlandı';
  }

  @override
  String get removeCoverPhoto => 'Kapağı Kaldır';

  @override
  String get notificationTitle => 'Bildirim';

  @override
  String get markAsReadNotification => 'Okundu olarak işaretle';

  @override
  String get deleteNotification => 'Sil';

  @override
  String get colorTheme => 'Renk Teması';

  @override
  String lastBackup(String date) {
    return 'Son yedekleme: $date';
  }

  @override
  String get noBackupYet => 'Henüz yedekleme yapılmadı';

  @override
  String get backupNow => 'Yedekle';

  @override
  String get backupSubtitle => 'Kitaplarınızı buluta yedekleyin';

  @override
  String get restoreNow => 'Geri Yükle';

  @override
  String get restoreSubtitle => 'Buluttaki yedeği geri yükleyin';

  @override
  String booksBackedUp(int count) {
    return '$count kitap başarıyla yedeklendi';
  }

  @override
  String get backupFailed => 'Yedekleme başarısız';

  @override
  String get restoreConfirmTitle => 'Geri Yükle';

  @override
  String get restoreConfirmMessage =>
      'Buluttaki yedek geri yüklenecek. Mevcut kitaplarınız korunacak, yedekteki kitaplar eklenecektir. Devam etmek istiyor musunuz?';

  @override
  String booksRestored(int count) {
    return '$count kitap başarıyla geri yüklendi';
  }

  @override
  String get shareAppMessage =>
      'Bu Yıl Okuduklarım uygulamasını dene! Okuma hedeflerini takip et ve kitap koleksiyonunu yönet. 📚\n\nhttps://play.google.com/store/apps/details?id=com.example.booksthisyear';

  @override
  String get shareAppSubject => 'Bu Yıl Okuduklarım';

  @override
  String get feedbackEmailSubject => 'Bu Yıl Okuduklarım - Geri Bildirim';

  @override
  String get feedbackEmailBody => 'Merhaba,\n\n';

  @override
  String get statsLoading => 'İstatistikler yükleniyor...';

  @override
  String get statsError => 'İstatistikler yüklenemedi';

  @override
  String get startReadingToday => 'Bugün okumaya başla ve seri oluştur!';

  @override
  String get booksLabel => 'Kitap';

  @override
  String get addFavoritesHint =>
      'Sevdiğin kitapları favorilere ekle\nve kolayca ulaş';

  @override
  String get tapHeartHint => 'Kitap kartında kalp ikonuna dokun';

  @override
  String get noCurrentlyReading => 'Şu an okudun kitap yok';

  @override
  String get selectBookToRead => 'Bir kitap seç ve okumaya başla';

  @override
  String get selectBook => 'Kitap Seç →';

  @override
  String get tryDifferentKeywords =>
      'Farklı anahtar kelimeler dene\nveya yeni kitap ekle';

  @override
  String booksPerMonthGreat(String count) {
    return 'Ayda $count kitap okuyorsun - harika bir tempo!';
  }

  @override
  String booksPerMonthSteady(String count) {
    return 'Ayda $count kitap ile istikrarlı gidiyorsun.';
  }

  @override
  String totalBooksRead(int count) {
    return 'Bu yıl $count kitap okudun. Her kitap değerli!';
  }

  @override
  String pagesReadInsight(int pages, int books) {
    return '$pages sayfa okudun - bu $books ortalama kitap!';
  }

  @override
  String pagesPerDayBookworm(int count) {
    return 'Günde $count sayfa - kitap kurdu!';
  }

  @override
  String pagesPerDayAverage(int count) {
    return 'Günde ortalama $count sayfa okuyorsun.';
  }

  @override
  String get addBooksForStats =>
      'Kitap ekleyerek kişisel istatistiklerini oluştur!';

  @override
  String get everyBookIsAStep => 'Her kitap bir adım. Devam et!';

  @override
  String get addGenreHint =>
      'Kitaplarına tür ekleyerek\nistatistiklerini zenginleştir';

  @override
  String get halfwayThere => '📚 Yarıyı geçtin! Devam et!';

  @override
  String get everyBookNewWorld => '✨ Her kitap yeni bir dünya. Okumaya devam!';

  @override
  String get firstStepImportant => '📖 İlk adım en önemlisi. Başla!';

  @override
  String goalBooksCount(int count) {
    return ' / $count kitap';
  }

  @override
  String tooltipBooks(int count) {
    return '$count kitap';
  }

  @override
  String daysCount(int count) {
    return '$count gün';
  }

  @override
  String get readingStreakLabel => 'Okuma serisi';

  @override
  String get streakDaysLabel => 'Gün Seri';

  @override
  String streakDaysFire(int count) {
    return '$count günlük seri! 🔥';
  }

  @override
  String keepStreakAlive(int count) {
    return '$count günlük seriyi koru!';
  }

  @override
  String get didntReadToday => 'Bugün henüz okumadın, serini kaybetme!';

  @override
  String greatStreak(int count) {
    return '🔥 $count günlük seri! Muhteşem gidiyorsun!';
  }

  @override
  String get goalCompleted => '🎉 Yıllık hedefini tamamladın! Yeni hedef koy?';

  @override
  String get monthJan => 'O';

  @override
  String get monthFeb => 'Ş';

  @override
  String get monthMar => 'M';

  @override
  String get monthApr => 'N';

  @override
  String get monthMay => 'M';

  @override
  String get monthJun => 'H';

  @override
  String get monthJul => 'T';

  @override
  String get monthAug => 'A';

  @override
  String get monthSep => 'E';

  @override
  String get monthOct => 'E';

  @override
  String get monthNov => 'K';

  @override
  String get monthDec => 'A';

  @override
  String get dayMon => 'Pt';

  @override
  String get dayTue => 'Sa';

  @override
  String get dayWed => 'Ça';

  @override
  String get dayThu => 'Pe';

  @override
  String get dayFri => 'Cu';

  @override
  String get daySat => 'Ct';

  @override
  String get daySun => 'Pa';

  @override
  String get viewOnboarding => 'Tanıtımı Gör';

  @override
  String get tutorial => 'Tanıtım';

  @override
  String get onboardingWelcomeTitle => 'Okuma Yolculuğun\nBurada Başlıyor';

  @override
  String get onboardingWelcomeSubtitle =>
      'Okuduğun kitapları takip et,\nnotlar al ve hedeflerine ulaş';

  @override
  String get onboardingTrackTitle => 'Her Şeyi Takip Et';

  @override
  String get onboardingTrackFeature1 => 'Okuduğun ve okuyacağın kitaplar';

  @override
  String get onboardingTrackFeature2 => 'Notlar ve alıntılar';

  @override
  String get onboardingTrackFeature3 => 'Detaylı okuma istatistikleri';

  @override
  String get onboardingTrackFeature4 => 'Günlük okuma serisi';

  @override
  String get onboardingGoalTitle => 'Yıllık Hedefini Belirle';

  @override
  String get onboardingGoalSubtitle => 'Bu yıl kaç kitap okumak istiyorsun?';

  @override
  String get goalPerMonth1 => 'Ayda 1';

  @override
  String get goalPerMonth2 => 'Ayda 2';

  @override
  String get goalPerMonth3 => 'Ayda 3';

  @override
  String get goalPerWeek1 => 'Haftada 1';

  @override
  String get encouragement12 => 'Harika başlangıç! Tutarlılık önemli.';

  @override
  String get encouragement24 => 'Güzel hedef! Haftada yarım kitap.';

  @override
  String get encouragement36 => 'İddialı! Her 10 günde bir kitap.';

  @override
  String get encouragement52 => 'Kitap kurdu! Haftada bir kitap hedefi.';

  @override
  String get continueReading => 'Okumaya Devam Et';

  @override
  String continueReadingMessage(String title) {
    return '\"$title\" kitabını okumaya devam etmeyi unutma!';
  }

  @override
  String get congratulations => 'Tebrikler! 🎉';

  @override
  String booksFinishedThisYear(int count) {
    return 'Bu yıl $count kitap bitirdin!';
  }

  @override
  String get readingSuggestion => 'Okuma Önerisi';

  @override
  String booksWaitingInList(int count) {
    return 'Okuma listende $count kitap bekliyor. Yeni bir kitaba başlamaya ne dersin?';
  }

  @override
  String minutesAgo(int count) {
    return '$count dakika önce';
  }

  @override
  String hoursAgo(int count) {
    return '$count saat önce';
  }

  @override
  String daysAgo(int count) {
    return '$count gün önce';
  }
}
