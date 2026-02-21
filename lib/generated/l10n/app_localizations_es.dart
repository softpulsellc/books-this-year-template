// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Libros Este Año';

  @override
  String get home => 'Inicio';

  @override
  String get library => 'Biblioteca';

  @override
  String get stats => 'Estadísticas';

  @override
  String get settings => 'Ajustes';

  @override
  String get booksThisYear => 'Libros Este Año';

  @override
  String get booksFinished => 'Libros Terminados';

  @override
  String get yearlyGoal => 'Meta de Lectura (Anual)';

  @override
  String booksRemaining(int count) {
    return '$count libros restantes';
  }

  @override
  String get goalReached => '¡Meta alcanzada! 🎉';

  @override
  String get quickAdd => 'Añadir Rápido';

  @override
  String get addBook => 'Añadir Libro';

  @override
  String get editBook => 'Editar Libro';

  @override
  String get bookTitle => 'Título del Libro';

  @override
  String get author => 'Autor';

  @override
  String get status => 'Estado';

  @override
  String get toRead => 'Por Leer';

  @override
  String get reading => 'Leyendo';

  @override
  String get finished => 'Terminado';

  @override
  String get abandoned => 'Abandonado';

  @override
  String get startDate => 'Fecha de Inicio';

  @override
  String get finishDate => 'Fecha de Finalización';

  @override
  String get tags => 'Etiquetas';

  @override
  String get tagsHint => 'Ficción, Ciencia Ficción, Clásico';

  @override
  String get genre => 'Género';

  @override
  String get selectGenre => 'Seleccionar Género';

  @override
  String get fiction => 'Ficción';

  @override
  String get nonFiction => 'No Ficción';

  @override
  String get mystery => 'Misterio';

  @override
  String get thriller => 'Thriller';

  @override
  String get romance => 'Romance';

  @override
  String get scienceFiction => 'Ciencia Ficción';

  @override
  String get fantasy => 'Fantasía';

  @override
  String get biography => 'Biografía';

  @override
  String get history => 'Historia';

  @override
  String get selfHelp => 'Autoayuda';

  @override
  String get business => 'Negocios';

  @override
  String get philosophy => 'Filosofía';

  @override
  String get poetry => 'Poesía';

  @override
  String get other => 'Otro';

  @override
  String get addBookImage => 'Añadir Imagen del Libro';

  @override
  String get takePhoto => 'Tomar Foto';

  @override
  String get chooseFromGallery => 'Elegir de Galería';

  @override
  String get removeImage => 'Eliminar Imagen';

  @override
  String get currentlyReading => 'Leyendo Actualmente';

  @override
  String get notes => 'Notas';

  @override
  String get addNote => 'Añadir Nota';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get search => 'Buscar';

  @override
  String get filter => 'Filtrar';

  @override
  String get all => 'Todos';

  @override
  String get noBooks => 'Aún no hay libros';

  @override
  String get noBooksDescription => 'Comienza a seguir tu viaje de lectura';

  @override
  String get recentlyAdded => 'Añadidos Recientemente';

  @override
  String get toReadList => 'Lista de Lectura';

  @override
  String get favorites => 'Mis Favoritos';

  @override
  String get totalFinished => 'Total Terminados';

  @override
  String get finishedThisMonth => 'Este Mes';

  @override
  String get topAuthor => 'Autor Principal';

  @override
  String get averageTime => 'Tiempo Promedio';

  @override
  String days(int count) {
    return '$count días';
  }

  @override
  String get advancedStats => 'Estadísticas Avanzadas';

  @override
  String get monthlyBreakdown => 'Desglose Mensual';

  @override
  String get tagDistribution => 'Distribución de Etiquetas';

  @override
  String get genreDistribution => 'Distribución de Géneros';

  @override
  String get last30Days => 'Últimos 30 Días';

  @override
  String get premiumRequired => 'Premium Requerido';

  @override
  String get premiumFeature => 'Esta función es para miembros premium';

  @override
  String get unlockPremium => 'Desbloquear con Premium';

  @override
  String get getPremium => 'Obtener Premium';

  @override
  String get yearlySubscription => 'Suscripción Anual';

  @override
  String get lifetimePurchase => 'Compra de por Vida';

  @override
  String get bestValue => 'Mejor Valor';

  @override
  String get restorePurchases => 'Restaurar Compras';

  @override
  String get purchaseSuccess => '¡Compra exitosa!';

  @override
  String get purchaseFailed => 'Compra fallida';

  @override
  String get purchaseCancelled => 'Compra cancelada';

  @override
  String get restoreSuccess => 'Respaldo restaurado';

  @override
  String get restoreFailed => 'Restauración fallida';

  @override
  String get export => 'Exportar';

  @override
  String get exportCSV => 'Exportar CSV';

  @override
  String get exportPDF => 'Exportar PDF';

  @override
  String get backup => 'Respaldo';

  @override
  String get restore => 'Restaurar';

  @override
  String get createBackup => 'Crear Respaldo';

  @override
  String get restoreBackup => 'Restaurar Respaldo';

  @override
  String get backupSuccess => 'Respaldo creado';

  @override
  String get theme => 'Tema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get language => 'Idioma';

  @override
  String get about => 'Acerca de';

  @override
  String get privacy => 'Política de Privacidad';

  @override
  String get terms => 'Términos de Servicio';

  @override
  String get version => 'Versión';

  @override
  String get setGoal => 'Establecer Meta';

  @override
  String get editGoal => 'Editar Meta';

  @override
  String get enterGoal => 'Ingresa tu meta anual';

  @override
  String get confirmDelete => '¿Eliminar este libro?';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get required => 'Requerido';

  @override
  String get optional => 'Opcional';

  @override
  String get addFinishDate => '¿Añadir fecha de finalización?';

  @override
  String get addFinishDateDescription =>
      'Este libro está marcado como terminado pero no tiene fecha de finalización';

  @override
  String get searchBookOnline => 'Buscar Libro en Línea';

  @override
  String get searchOnline => 'Buscar en Línea';

  @override
  String get manualEntry => 'Entrada Manual';

  @override
  String get scanBarcode => 'Escanear Código de Barras';

  @override
  String get scanBarcodeHint =>
      'Escanea el código de barras en la parte posterior del libro';

  @override
  String get purchaseLog => 'Registro de Compra';

  @override
  String get lendingInfo => 'Información de Préstamo';

  @override
  String get purchaseDate => 'Fecha de Compra';

  @override
  String get platform => 'Plataforma';

  @override
  String get price => 'Precio';

  @override
  String get borrowedDate => 'Fecha de Préstamo';

  @override
  String get dueDate => 'Fecha de Vencimiento';

  @override
  String get lender => 'Prestamista';

  @override
  String get notesOptional => 'Notas (Opcional)';

  @override
  String get isbn => 'ISBN';

  @override
  String get pageCount => 'Número de Páginas';

  @override
  String get publishedDate => 'Fecha de Publicación';

  @override
  String get description => 'Descripción';

  @override
  String get publisher => 'Editorial';

  @override
  String get addToFavorites => 'Añadir a Favoritos';

  @override
  String get removeFromFavorites => 'Eliminar de Favoritos';

  @override
  String get noFavorites => 'Aún no hay libros favoritos';

  @override
  String get camera => 'Cámara';

  @override
  String get gallery => 'Galería';

  @override
  String get selectDate => 'Seleccionar Fecha';

  @override
  String get today => 'Hoy';

  @override
  String get autoDateEnabled => 'Fecha automática establecida';

  @override
  String get currentPage => 'Página Actual';

  @override
  String get readingProgress => 'Progreso de Lectura';

  @override
  String get daysReading => 'Días leyendo';

  @override
  String get addPhoto => 'Añadir Foto';

  @override
  String get takePhotoNote => 'Tomar Foto para Nota';

  @override
  String get choosePhotoNote => 'Elegir Foto para Nota';

  @override
  String get noResultsFound => 'No se encontraron libros';

  @override
  String get pages => 'páginas';

  @override
  String get onboarding1Title => 'Sigue Tu Viaje de Lectura';

  @override
  String get onboarding1Description =>
      'Lleva un registro de todos los libros que lees durante el año. Establece metas y monitorea tu progreso.';

  @override
  String get onboarding2Title => 'Organiza Tu Biblioteca';

  @override
  String get onboarding2Description =>
      'Categoriza libros por estado, añade etiquetas y crea tu lista de lectura personal.';

  @override
  String get onboarding3Title => 'Toma Notas y Sigue el Progreso';

  @override
  String get onboarding3Description =>
      'Añade notas con fotos, sigue tu progreso de lectura y ve estadísticas detalladas.';

  @override
  String get onboarding4Title => 'Desbloquea Funciones Premium';

  @override
  String get onboarding4Description =>
      'Obtén acceso a estadísticas avanzadas, libros ilimitados y exporta tus datos de lectura.';

  @override
  String get getStarted => 'Comenzar';

  @override
  String get next => 'Siguiente';

  @override
  String get skip => 'Saltar';

  @override
  String get bookDetails => 'Detalles del Libro';

  @override
  String get searchMillionsOfBooks => 'Busca millones de libros en línea';

  @override
  String get unknownAuthor => 'Autor Desconocido';

  @override
  String get editPurchaseInfo => 'Editar Información de Compra';

  @override
  String get editLendingInfo => 'Editar Información de Préstamo';

  @override
  String get photoNote => 'Nota fotográfica';

  @override
  String get tapHeartToAddFavorites =>
      'Toca el ícono del corazón en cualquier libro para agregarlo a favoritos';

  @override
  String get textNote => 'Nota de texto';

  @override
  String get noToReadBooks => 'Aún no hay libros en tu lista de lectura';

  @override
  String get howToAddBook => '¿Cómo te gustaría añadir un libro?';

  @override
  String get searchOnlineDescription => 'Busca millones de libros en línea';

  @override
  String get manualEntryDescription =>
      'Ingresa los detalles del libro manualmente';

  @override
  String get bookAddedSuccessfully => '¡Libro añadido exitosamente!';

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
  String get markAsRead => 'Marcar como Leído';

  @override
  String get selectFinishDate => 'Seleccionar Fecha de Finalización';

  @override
  String get updatePage => 'Actualizar Página';

  @override
  String get pageProgress => 'Progreso de Página';

  @override
  String get readingGoal => 'Meta de Lectura';

  @override
  String get appearance => 'Apariencia';

  @override
  String get data => 'Datos';

  @override
  String get aboutApp => 'Acerca de';

  @override
  String get upgradeToPremium => 'Actualizar a Premium';

  @override
  String get unlockAllFeatures => 'Desbloquear todas las funciones';

  @override
  String get exportData => 'Exportar Datos';

  @override
  String get exportDataSubtitle => 'Exportar como CSV o PDF';

  @override
  String get backupData => 'Respaldo';

  @override
  String get backupDataSubtitle => 'Respaldar tus datos';

  @override
  String get rateApp => 'Calificar App';

  @override
  String get shareWithFriends => 'Compartir con Amigos';

  @override
  String get feedback => 'Comentarios';

  @override
  String get couldNotOpenStore => 'No se pudo abrir la tienda';

  @override
  String get couldNotOpenEmail => 'No se pudo abrir la app de correo';

  @override
  String get csvCreated => 'Archivo CSV creado';

  @override
  String get pdfCreated => 'Archivo PDF creado';

  @override
  String get exportError => 'Error de exportación';

  @override
  String get pdfError => 'Error al crear PDF';

  @override
  String get settingsLoadError => 'No se pudieron cargar los ajustes';

  @override
  String get excelCompatible => 'Compatible con Excel';

  @override
  String get printableReport => 'Informe imprimible';

  @override
  String get books => 'libros';

  @override
  String get inYourFavorites => 'en tus favoritos';

  @override
  String get goodMorning => 'Buenos días';

  @override
  String get goodAfternoon => 'Buenas tardes';

  @override
  String get goodEvening => 'Buenas noches';

  @override
  String get updatePageTitle => 'Actualizar Página';

  @override
  String get coverPhoto => 'Foto de Portada';

  @override
  String get removeCover => 'Eliminar Portada';

  @override
  String get completed => 'completado';

  @override
  String get seeAll => 'Ver Todo';

  @override
  String get dailyStreak => 'Racha Diaria';

  @override
  String get mon => 'Lun';

  @override
  String get tue => 'Mar';

  @override
  String get wed => 'Mié';

  @override
  String get thu => 'Jue';

  @override
  String get fri => 'Vie';

  @override
  String get sat => 'Sáb';

  @override
  String get sun => 'Dom';

  @override
  String streakDays(int count) {
    return 'Racha de $count días';
  }

  @override
  String get keepItUp => '¡Sigue así!';

  @override
  String get startReading => '¡Empieza a leer hoy!';

  @override
  String get expandYourLibrary => 'Amplía tu biblioteca';

  @override
  String get tips => 'Consejos';

  @override
  String get tipSearchOnline =>
      'Busca en línea para encontrar libros con portadas y detalles automáticamente';

  @override
  String get tipBarcode =>
      'Escanea el código de barras del libro para una entrada rápida';

  @override
  String get tipManual =>
      'Usa la entrada manual para libros no encontrados en línea';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get noNotifications => 'Sin notificaciones';

  @override
  String get noNotificationsDescription =>
      '¡Estás al día! Vuelve más tarde para actualizaciones.';

  @override
  String get showMore => 'Mostrar más';

  @override
  String get showLess => 'Mostrar menos';

  @override
  String get noAds => 'Sin Anuncios';

  @override
  String get noAdsDesc => 'Disfruta leyendo sin interrupciones';

  @override
  String get unlimitedBooks => 'Libros Ilimitados';

  @override
  String get unlimitedBooksDesc => 'Añade todos los libros que quieras';

  @override
  String get advancedStatsDesc => 'Análisis detallado y gráficos';

  @override
  String get cloudBackup => 'Copia de Seguridad en la Nube';

  @override
  String get cloudBackupDesc => 'Mantén tus datos seguros y sincronizados';

  @override
  String get pdfExport => 'Exportar PDF';

  @override
  String get pdfExportDesc => 'Exporta tu lista de libros como PDF';

  @override
  String get customThemes => 'Temas Personalizados';

  @override
  String get customThemesDesc => 'Personaliza tu experiencia de lectura';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get yearly => 'Yearly';

  @override
  String get year => 'año';

  @override
  String get subscribe => 'Suscribirse Ahora';

  @override
  String get cancelAnytime => 'Cancela cuando quieras';

  @override
  String get noPurchasesToRestore => 'No hay compras para restaurar';

  @override
  String get welcomeToPremium =>
      '¡Bienvenido a Premium! Disfruta de todas las funciones.';

  @override
  String get continueText => 'Continuar';

  @override
  String get close => 'Cerrar';

  @override
  String get yearlyPrice => '\$15.99/año';

  @override
  String get onboardingPremiumTitle => 'Desbloquea Todo Tu Potencial';

  @override
  String get onboardingPremiumSubtitle =>
      'Aprovecha al máximo tu viaje de lectura';

  @override
  String get maybeLater => 'Quizás Después';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get recentlyAddedSort => 'Añadido recientemente';

  @override
  String get bookTitleSort => 'Título del libro';

  @override
  String get authorNameSort => 'Nombre del autor';

  @override
  String booksCount(int count) {
    return '$count libros';
  }

  @override
  String get congratsGoalReached => '¡Felicidades! ¡Alcanzaste tu meta!';

  @override
  String get readingStreak => 'Racha de Lectura';

  @override
  String get currentStreak => 'Racha Actual';

  @override
  String get longestStreak => 'Racha Más Larga';

  @override
  String get thisWeek => 'Esta Semana';

  @override
  String get monthlyReading => 'Lectura Mensual';

  @override
  String get detailedStats => 'Estadísticas Detalladas';

  @override
  String get totalBooks => 'Total de Libros';

  @override
  String get totalPages => 'Total de Páginas';

  @override
  String get avgPagesPerBook => 'Pág. Promedio/Libro';

  @override
  String get avgDaysPerBook => 'Días Promedio/Libro';

  @override
  String get mostReadGenre => 'Género Más Leído';

  @override
  String get mostReadAuthor => 'Autor Más Leído';

  @override
  String get completionRate => 'Tasa de Finalización';

  @override
  String get pagesRead => 'Páginas Leídas';

  @override
  String percentCompleted(int percent) {
    return '$percent% completado';
  }

  @override
  String get removeCoverPhoto => 'Eliminar Portada';

  @override
  String get notificationTitle => 'Notificación';

  @override
  String get markAsReadNotification => 'Marcar como leído';

  @override
  String get deleteNotification => 'Eliminar';

  @override
  String get colorTheme => 'Tema de Color';

  @override
  String lastBackup(String date) {
    return 'Última copia: $date';
  }

  @override
  String get noBackupYet => 'Aún no hay copia de seguridad';

  @override
  String get backupNow => 'Respaldar';

  @override
  String get backupSubtitle => 'Respalda tus libros en la nube';

  @override
  String get restoreNow => 'Restaurar';

  @override
  String get restoreSubtitle => 'Restaurar copia de la nube';

  @override
  String booksBackedUp(int count) {
    return '$count libros respaldados exitosamente';
  }

  @override
  String get backupFailed => 'Respaldo fallido';

  @override
  String get restoreConfirmTitle => 'Restaurar Copia';

  @override
  String get restoreConfirmMessage =>
      'Se restaurará la copia de la nube. Tus libros existentes se mantendrán, los libros de la copia se agregarán. ¿Deseas continuar?';

  @override
  String booksRestored(int count) {
    return '$count libros restaurados exitosamente';
  }

  @override
  String get shareAppMessage =>
      '¡Prueba la app Libros Este Año! Sigue tus metas de lectura y gestiona tu colección. 📚\n\nhttps://play.google.com/store/apps/details?id=com.example.booksthisyear';

  @override
  String get shareAppSubject => 'Libros Este Año';

  @override
  String get feedbackEmailSubject => 'Libros Este Año - Comentarios';

  @override
  String get feedbackEmailBody => 'Hola,\n\n';

  @override
  String get statsLoading => 'Cargando estadísticas...';

  @override
  String get statsError => 'No se pudieron cargar las estadísticas';

  @override
  String get startReadingToday => '¡Empieza a leer hoy y crea una racha!';

  @override
  String get booksLabel => 'Libros';

  @override
  String get addFavoritesHint =>
      'Añade tus libros favoritos\ny accédelos fácilmente';

  @override
  String get tapHeartHint => 'Toca el icono del corazón en una tarjeta';

  @override
  String get noCurrentlyReading => 'No estás leyendo ningún libro ahora';

  @override
  String get selectBookToRead => 'Selecciona un libro y empieza a leer';

  @override
  String get selectBook => 'Seleccionar Libro →';

  @override
  String get tryDifferentKeywords =>
      'Prueba diferentes palabras clave\no añade un nuevo libro';

  @override
  String booksPerMonthGreat(String count) {
    return '¡Lees $count libros al mes - gran ritmo!';
  }

  @override
  String booksPerMonthSteady(String count) {
    return 'Lees $count libros al mes - progreso constante.';
  }

  @override
  String totalBooksRead(int count) {
    return 'Leíste $count libros este año. ¡Cada libro cuenta!';
  }

  @override
  String pagesReadInsight(int pages, int books) {
    return 'Leíste $pages páginas - ¡eso son $books libros promedio!';
  }

  @override
  String pagesPerDayBookworm(int count) {
    return '¡$count páginas por día - ratón de biblioteca!';
  }

  @override
  String pagesPerDayAverage(int count) {
    return 'Lees un promedio de $count páginas por día.';
  }

  @override
  String get addBooksForStats =>
      '¡Añade libros para crear tus estadísticas personales!';

  @override
  String get everyBookIsAStep => 'Cada libro es un paso. ¡Sigue adelante!';

  @override
  String get addGenreHint =>
      'Añade géneros a tus libros\npara enriquecer tus estadísticas';

  @override
  String get halfwayThere => '📚 ¡Pasaste la mitad! ¡Sigue así!';

  @override
  String get everyBookNewWorld =>
      '✨ Cada libro es un nuevo mundo. ¡Sigue leyendo!';

  @override
  String get firstStepImportant =>
      '📖 El primer paso es el más importante. ¡Empieza!';

  @override
  String goalBooksCount(int count) {
    return ' / $count libros';
  }

  @override
  String tooltipBooks(int count) {
    return '$count libros';
  }

  @override
  String daysCount(int count) {
    return '$count días';
  }

  @override
  String get readingStreakLabel => 'Racha de lectura';

  @override
  String get streakDaysLabel => 'Días Racha';

  @override
  String streakDaysFire(int count) {
    return '¡$count días de racha! 🔥';
  }

  @override
  String keepStreakAlive(int count) {
    return '¡Mantén tu racha de $count días!';
  }

  @override
  String get didntReadToday => '¡No has leído hoy, no pierdas tu racha!';

  @override
  String greatStreak(int count) {
    return '🔥 ¡$count días de racha! ¡Lo estás haciendo genial!';
  }

  @override
  String get goalCompleted =>
      '🎉 ¡Completaste tu meta anual! ¿Establecer una nueva?';

  @override
  String get monthJan => 'E';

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
  String get dayWed => 'X';

  @override
  String get dayThu => 'J';

  @override
  String get dayFri => 'V';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'D';

  @override
  String get viewOnboarding => 'Ver Tutorial';

  @override
  String get tutorial => 'Tutorial';

  @override
  String get onboardingWelcomeTitle => 'Tu Viaje de Lectura\nComienza Aquí';

  @override
  String get onboardingWelcomeSubtitle =>
      'Sigue los libros que lees,\ntoma notas y alcanza tus metas';

  @override
  String get onboardingTrackTitle => 'Rastrea Todo';

  @override
  String get onboardingTrackFeature1 => 'Libros leídos y por leer';

  @override
  String get onboardingTrackFeature2 => 'Notas y citas';

  @override
  String get onboardingTrackFeature3 => 'Estadísticas detalladas';

  @override
  String get onboardingTrackFeature4 => 'Racha de lectura diaria';

  @override
  String get onboardingGoalTitle => 'Establece Tu Meta Anual';

  @override
  String get onboardingGoalSubtitle => '¿Cuántos libros quieres leer este año?';

  @override
  String get goalPerMonth1 => '1 por mes';

  @override
  String get goalPerMonth2 => '2 por mes';

  @override
  String get goalPerMonth3 => '3 por mes';

  @override
  String get goalPerWeek1 => '1 por semana';

  @override
  String get encouragement12 => '¡Gran comienzo! La constancia es clave.';

  @override
  String get encouragement24 => '¡Buena meta! Medio libro por semana.';

  @override
  String get encouragement36 => '¡Ambicioso! Un libro cada 10 días.';

  @override
  String get encouragement52 => '¡Ratón de biblioteca! Un libro por semana.';

  @override
  String get continueReading => 'Continuar Leyendo';

  @override
  String continueReadingMessage(String title) {
    return '¡No olvides continuar leyendo \"$title\"!';
  }

  @override
  String get congratulations => '¡Felicidades! 🎉';

  @override
  String booksFinishedThisYear(int count) {
    return '¡Terminaste $count libros este año!';
  }

  @override
  String get readingSuggestion => 'Sugerencia de Lectura';

  @override
  String booksWaitingInList(int count) {
    return '$count libros esperan en tu lista. ¿Qué tal empezar uno nuevo?';
  }

  @override
  String minutesAgo(int count) {
    return 'hace $count minutos';
  }

  @override
  String hoursAgo(int count) {
    return 'hace $count horas';
  }

  @override
  String daysAgo(int count) {
    return 'hace $count días';
  }
}
