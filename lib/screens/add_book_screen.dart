import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:dio/dio.dart';
// import 'package:mobile_scanner/mobile_scanner.dart'; // Disabled due to Firebase conflict
import '../generated/l10n/app_localizations.dart';
import '../data/models/book_model.dart';
import '../providers/books_provider.dart';
import '../providers/premium_provider.dart';
import '../services/google_books_service.dart';
import '../design_system/app_theme.dart';
import 'add_book_options_screen.dart';
import '../utils/premium_limits.dart';
import '../services/ad_service.dart';
import '../providers/settings_provider.dart';

class AddBookScreen extends ConsumerStatefulWidget {
  final AddBookMode initialMode;

  const AddBookScreen({super.key, this.initialMode = AddBookMode.manual});

  @override
  ConsumerState<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends ConsumerState<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _tagsController = TextEditingController();
  final _searchController = TextEditingController();
  final _publisherController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  BookStatus _status = BookStatus.toRead;
  DateTime? _startDate;
  DateTime? _finishDate;
  String? _genre;
  String? _imagePath;
  bool _isFavorite = false;
  
  // New fields
  String? _isbn;
  int? _pageCount;
  String? _publishedDate;
  PurchaseInfo? _purchaseInfo;
  LendingInfo? _lendingInfo;
  
  List<GoogleBook> _searchResults = [];
  bool _isSearching = false;
  bool _showSearchResults = false;
  bool _showScanner = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialMode == AddBookMode.online) {
      setState(() => _showSearchResults = true);
    } else if (widget.initialMode == AddBookMode.barcode) {
      setState(() => _showScanner = true);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _tagsController.dispose();
    _searchController.dispose();
    _publisherController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isPremium = ref.watch(premiumStatusProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
      appBar: AppBar(
        backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(AppTheme.space8),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkSurface : AppTheme.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              boxShadow: isDark ? null : AppTheme.shadowSm,
            ),
            child: Icon(
              Icons.arrow_back_rounded,
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
              size: 20,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.addBook,
          style: AppTheme.titleLarge.copyWith(
            color: isDark ? AppTheme.white : AppTheme.warmGray900,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          if (!_showSearchResults)
            IconButton(
              icon: Container(
                padding: const EdgeInsets.all(AppTheme.space8),
                decoration: BoxDecoration(
                  color: _isFavorite ? AppTheme.error.withOpacity(0.1) : (isDark ? AppTheme.darkSurface : AppTheme.white),
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  boxShadow: isDark ? null : AppTheme.shadowSm,
                ),
                child: Icon(
                  _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: _isFavorite ? AppTheme.error : (isDark ? AppTheme.white : AppTheme.warmGray900),
                  size: 20,
                ),
              ),
              onPressed: () {
                HapticFeedback.lightImpact();
                // If title is filled, save book as favorite immediately
                if (_titleController.text.trim().isNotEmpty && !_isFavorite) {
                  _saveAsFavorite();
                } else {
                  setState(() => _isFavorite = !_isFavorite);
                }
              },
            ),
          const SizedBox(width: AppTheme.space8),
        ],
      ),
      body: _showScanner
          ? _buildScanner(context, l10n)
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Search from Google Books (only if in online mode or showing results)
                  if (_showSearchResults) ...[
                    _SearchBar(
                      controller: _searchController,
                      onSearch: _searchBooks,
                      isSearching: _isSearching,
                      onClose: () => Navigator.pop(context),
                      l10n: l10n,
                    ),
                    const SizedBox(height: 12),
                    // Always show Manual Entry button at top
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: OutlinedButton.icon(
                        onPressed: () => setState(() => _showSearchResults = false),
                        icon: const Icon(Icons.edit),
                        label: Text(l10n.manualEntry),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        ),
                      ),
                    ),
                    if (_isSearching)
                      const Center(child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator()))
                    else if (_searchResults.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(32),
                        child: Center(
                          child: Text(
                            _searchController.text.isEmpty
                                ? l10n.searchMillionsOfBooks
                                : l10n.noResultsFound,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.outline,
                                ),
                          ),
                        ),
                      )
                    else
                      ..._searchResults.map((book) => _BookSearchResultCard(
                            book: book,
                            onTap: () => _selectBook(book),
                            onFavorite: () => _addBookAsFavorite(book),
                          )),
                  ],
                  
                  // Manual Entry Section - Only show when not in search mode
                  if (!_showSearchResults) ...[
                  // Book Cover Section
                  Container(
                    padding: const EdgeInsets.all(AppTheme.space16),
                    decoration: BoxDecoration(
                      color: isDark ? AppTheme.darkSurface : AppTheme.white,
                      borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                      boxShadow: isDark ? null : AppTheme.shadowSm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.coverPhoto,
                          style: AppTheme.labelMedium.copyWith(
                            color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                          ),
                        ),
                        const SizedBox(height: AppTheme.space12),
                        Row(
                          children: [
                            // Cover preview
                            Container(
                              width: 80,
                              height: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                                color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                                child: _imagePath != null && _imagePath!.isNotEmpty
                                    ? Image.file(
                                        File(_imagePath!),
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => _buildPlaceholderCover(isDark),
                                      )
                                    : _buildPlaceholderCover(isDark),
                              ),
                            ),
                            const SizedBox(width: AppTheme.space16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _ActionButton(
                                    icon: Icons.photo_library_rounded,
                                    label: l10n.gallery,
                                    onTap: () => _pickImage(ImageSource.gallery),
                                    isDark: isDark,
                                  ),
                                  const SizedBox(height: AppTheme.space8),
                                  _ActionButton(
                                    icon: Icons.camera_alt_rounded,
                                    label: l10n.camera,
                                    onTap: () => _pickImage(ImageSource.camera),
                                    isDark: isDark,
                                  ),
                                  if (_imagePath != null && _imagePath!.isNotEmpty) ...[
                                    const SizedBox(height: AppTheme.space8),
                                    GestureDetector(
                                      onTap: () => setState(() => _imagePath = null),
                                      child: Text(
                                        l10n.removeCover,
                                        style: AppTheme.labelSmall.copyWith(
                                          color: AppTheme.error,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 300.ms),
                  
                  const SizedBox(height: 20),
                  
                  // Title
                  TextFormField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      labelText: '${l10n.bookTitle} *',
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return l10n.required;
                      }
                      return null;
                    },
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Author
                  TextFormField(
                    controller: _authorController,
                    decoration: InputDecoration(
                      labelText: '${l10n.author} *',
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return l10n.required;
                      }
                      return null;
                    },
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Genre
                  DropdownButtonFormField<String>(
                    value: _genre,
                    decoration: InputDecoration(
                      labelText: l10n.genre,
                      border: const OutlineInputBorder(),
                    ),
                    items: [
                      DropdownMenuItem(value: 'fiction', child: Text(l10n.fiction)),
                      DropdownMenuItem(value: 'nonFiction', child: Text(l10n.nonFiction)),
                      DropdownMenuItem(value: 'mystery', child: Text(l10n.mystery)),
                      DropdownMenuItem(value: 'thriller', child: Text(l10n.thriller)),
                      DropdownMenuItem(value: 'romance', child: Text(l10n.romance)),
                      DropdownMenuItem(value: 'scienceFiction', child: Text(l10n.scienceFiction)),
                      DropdownMenuItem(value: 'fantasy', child: Text(l10n.fantasy)),
                      DropdownMenuItem(value: 'biography', child: Text(l10n.biography)),
                      DropdownMenuItem(value: 'history', child: Text(l10n.history)),
                      DropdownMenuItem(value: 'selfHelp', child: Text(l10n.selfHelp)),
                      DropdownMenuItem(value: 'business', child: Text(l10n.business)),
                      DropdownMenuItem(value: 'philosophy', child: Text(l10n.philosophy)),
                      DropdownMenuItem(value: 'poetry', child: Text(l10n.poetry)),
                      DropdownMenuItem(value: 'other', child: Text(l10n.other)),
                    ],
                    onChanged: (value) => setState(() => _genre = value),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Status
                  DropdownButtonFormField<BookStatus>(
                    value: _status,
                    decoration: InputDecoration(
                      labelText: l10n.status,
                      border: const OutlineInputBorder(),
                    ),
                    items: [
                      DropdownMenuItem(
                        value: BookStatus.toRead,
                        child: Text(l10n.toRead),
                      ),
                      DropdownMenuItem(
                        value: BookStatus.reading,
                        child: Text(l10n.reading),
                      ),
                      DropdownMenuItem(
                        value: BookStatus.finished,
                        child: Text(l10n.finished),
                      ),
                      DropdownMenuItem(
                        value: BookStatus.abandoned,
                        child: Text(l10n.abandoned),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _status = value;
                          _updateDatesForStatus(value);
                        });
                      }
                    },
                  ),
                  
                  // Date info based on status
                  if (_status != BookStatus.toRead) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, size: 16, color: Colors.blue[700]),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _status == BookStatus.reading
                                  ? '${l10n.autoDateEnabled}: ${l10n.today}'
                                  : _status == BookStatus.finished
                                      ? '${l10n.autoDateEnabled}: ${l10n.startDate} & ${l10n.finishDate}'
                                      : '${l10n.autoDateEnabled}',
                              style: TextStyle(color: Colors.blue[700], fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  
                  // Start Date
                  if (_status == BookStatus.reading || _status == BookStatus.abandoned || _status == BookStatus.finished) ...[
                    const SizedBox(height: 16),
                    ListTile(
                      title: Text(l10n.startDate),
                      subtitle: Text(_startDate != null
                          ? '${_startDate!.day}/${_startDate!.month}/${_startDate!.year}'
                          : l10n.optional),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () => _selectStartDate(),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Theme.of(context).dividerColor),
                      ),
                    ),
                  ],
                  
                  // Finish Date (only for finished/abandoned)
                  if (_status == BookStatus.finished || _status == BookStatus.abandoned) ...[
                    const SizedBox(height: 16),
                    ListTile(
                      title: Text(_status == BookStatus.finished ? l10n.finishDate : l10n.finishDate),
                      subtitle: Text(_finishDate != null
                          ? '${_finishDate!.day}/${_finishDate!.month}/${_finishDate!.year}'
                          : l10n.optional),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () => _selectFinishDate(),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Theme.of(context).dividerColor),
                      ),
                    ),
                  ],
                  
                  const SizedBox(height: 16),
                  
                  // Tags
                  TextFormField(
                    controller: _tagsController,
                    decoration: InputDecoration(
                      labelText: l10n.tags,
                      hintText: l10n.tagsHint,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Book Details Section - Display only when data exists
                  if (_isbn != null || _pageCount != null || _publisherController.text.isNotEmpty ||
                      _publishedDate != null || _descriptionController.text.isNotEmpty) ...[
                    Text(
                      l10n.bookDetails,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    
                    // ISBN - Read-only display
                    if (_isbn != null && _isbn!.isNotEmpty)
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.qr_code),
                          title: Text(l10n.isbn),
                          subtitle: Text(_isbn!),
                        ),
                      ),
                    
                    // Page Count - Read-only display
                    if (_pageCount != null)
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.menu_book),
                          title: Text(l10n.pageCount),
                          subtitle: Text('$_pageCount ${l10n.pages}'),
                        ),
                      ),
                    
                    // Publisher - Read-only display
                    if (_publisherController.text.isNotEmpty)
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.business),
                          title: Text(l10n.publisher),
                          subtitle: Text(_publisherController.text),
                        ),
                      ),
                    
                    // Published Date - Read-only display
                    if (_publishedDate != null && _publishedDate!.isNotEmpty)
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.calendar_today),
                          title: Text(l10n.publishedDate),
                          subtitle: Text(_publishedDate!),
                        ),
                      ),
                    
                    // Description - Read-only display with expandable text
                    if (_descriptionController.text.isNotEmpty)
                      _ExpandableDescriptionCard(
                        description: _descriptionController.text,
                        isDark: isDark,
                        l10n: l10n,
                      ),
                  ],
                  
                  const SizedBox(height: 20),
                  
                  // Purchase Log Button (Premium)
                  OutlinedButton.icon(
                    onPressed: () => _showPurchaseDialog(context, l10n, isPremium),
                    icon: Icon(_purchaseInfo != null ? Icons.edit : Icons.add),
                    label: Text(_purchaseInfo != null ? l10n.editPurchaseInfo : l10n.purchaseLog),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.all(12),
                    ),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // Lending Info Button (Premium)
                  OutlinedButton.icon(
                    onPressed: () => _showLendingDialog(context, l10n, isPremium),
                    icon: Icon(_lendingInfo != null ? Icons.edit : Icons.bookmark_border),
                    label: Text(_lendingInfo != null ? l10n.editLendingInfo : l10n.lendingInfo),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.all(12),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Save Button
                  FilledButton(
                    onPressed: _saveBook,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                    ),
                    child: Text(l10n.save),
                  ),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildScanner(BuildContext context, AppLocalizations l10n) {
    // Barcode scanner temporarily disabled due to Firebase/MLKit conflict
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.qr_code_scanner_rounded, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            'Barcode scanner temporarily unavailable',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => setState(() => _showScanner = false),
            child: Text('Use search instead'),
          ),
        ],
      ),
    );
  }

  void _updateDatesForStatus(BookStatus status) {
    final now = DateTime.now();
    switch (status) {
      case BookStatus.reading:
        _startDate ??= now;
        _finishDate = null;
        break;
      case BookStatus.finished:
        _startDate ??= now;
        _finishDate ??= now;
        break;
      case BookStatus.abandoned:
        _startDate ??= now;
        _finishDate ??= now;
        break;
      case BookStatus.toRead:
        _startDate = null;
        _finishDate = null;
        break;
    }
  }

  Future<void> _searchBooks(String query) async {
    if (query.trim().isEmpty) {
      setState(() => _searchResults = []);
      return;
    }

    setState(() => _isSearching = true);

    // Use Google Books API
    final results = await GoogleBooksService.searchBooks(query);

    setState(() {
      _searchResults = results;
      _isSearching = false;
    });
  }

  Future<void> _searchByISBN(String isbn) async {
    setState(() => _isSearching = true);

    final result = await GoogleBooksService.searchByISBN(isbn);

    if (result != null) {
      await _selectBook(result);
    }

    setState(() => _isSearching = false);
  }

  Future<void> _selectBook(GoogleBook googleBook) async {
    // Fill form with book data
    _titleController.text = googleBook.title;
    _authorController.text = googleBook.author ?? '';
    _isbn = googleBook.isbn;
    _pageCount = googleBook.pageCount;
    _descriptionController.text = googleBook.description ?? '';
    _publishedDate = googleBook.publishedDate;
    _publisherController.text = googleBook.publisher ?? '';
    
    // Map genre from API to local genre
    _genre = _mapGenreFromAPI(googleBook.categories);
    
    // Download and save cover image if available
    if (googleBook.thumbnailUrl != null) {
      try {
        final dio = Dio();
        final appDir = await getApplicationDocumentsDirectory();
        final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
        final savePath = '${appDir.path}/$fileName';
        
        await dio.download(
          googleBook.thumbnailUrl!,
          savePath,
        );
        
        setState(() => _imagePath = savePath);
      } catch (e) {
        // If image download fails, continue without it
      }
    }

    // Hide search results
    setState(() => _showSearchResults = false);
  }

  String? _mapGenreFromAPI(List<String> categories) {
    if (categories.isEmpty) return null;
    
    // Simple mapping - can be expanded
    final categoryLower = categories.first.toLowerCase();
    
    if (categoryLower.contains('fiction')) {
      if (categoryLower.contains('science')) return 'scienceFiction';
      if (categoryLower.contains('fantasy')) return 'fantasy';
      if (categoryLower.contains('mystery')) return 'mystery';
      if (categoryLower.contains('thriller')) return 'thriller';
      if (categoryLower.contains('romance')) return 'romance';
      return 'fiction';
    }
    if (categoryLower.contains('non') || categoryLower.contains('biography') || 
        categoryLower.contains('history') || categoryLower.contains('philosophy')) {
      if (categoryLower.contains('biography')) return 'biography';
      if (categoryLower.contains('history')) return 'history';
      if (categoryLower.contains('philosophy')) return 'philosophy';
      if (categoryLower.contains('self') || categoryLower.contains('business')) {
        return categoryLower.contains('business') ? 'business' : 'selfHelp';
      }
      return 'nonFiction';
    }
    if (categoryLower.contains('poetry')) return 'poetry';
    
    return 'other';
  }

  Future<void> _selectStartDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() => _startDate = date);
    }
  }

  Future<void> _selectFinishDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _finishDate ?? DateTime.now(),
      firstDate: _startDate ?? DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() => _finishDate = date);
    }
  }

  void _showImagePicker() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(l10n.takePhoto),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(l10n.chooseFromGallery),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    
    if (pickedFile != null) {
      final appDir = await getApplicationDocumentsDirectory();
      final fileName = '${DateTime.now().millisecondsSinceEpoch}${path.extension(pickedFile.path)}';
      final savedImage = await File(pickedFile.path).copy('${appDir.path}/$fileName');
      
      setState(() => _imagePath = savedImage.path);
    }
  }

  void _showPurchaseDialog(BuildContext context, AppLocalizations l10n, bool isPremium) {
    final platformController = TextEditingController(text: _purchaseInfo?.platform ?? '');
    final priceController = TextEditingController(text: _purchaseInfo?.price?.toString() ?? '');
    final currencyController = TextEditingController(text: _purchaseInfo?.currency ?? 'USD');
    DateTime? purchaseDate = _purchaseInfo?.purchaseDate;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(l10n.purchaseLog),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(l10n.purchaseDate),
                subtitle: Text(purchaseDate != null
                    ? '${purchaseDate!.day}/${purchaseDate!.month}/${purchaseDate!.year}'
                    : l10n.optional),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: purchaseDate ?? DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) {
                    setDialogState(() => purchaseDate = date);
                  }
                },
              ),
              const SizedBox(height: 8),
              TextField(
                controller: platformController,
                decoration: InputDecoration(
                  labelText: l10n.platform,
                  hintText: 'Amazon, Kindle, Bookstore...',
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: priceController,
                      decoration: InputDecoration(
                        labelText: l10n.price,
                        border: const OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 100,
                    child: TextField(
                      controller: currencyController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                setState(() {
                  if (platformController.text.isEmpty && 
                      priceController.text.isEmpty &&
                      purchaseDate == null) {
                    _purchaseInfo = null;
                  } else {
                    _purchaseInfo = PurchaseInfo(
                      purchaseDate: purchaseDate,
                      platform: platformController.text.isEmpty ? null : platformController.text,
                      price: priceController.text.isEmpty ? null : double.tryParse(priceController.text),
                      currency: currencyController.text.isEmpty ? null : currencyController.text,
                    );
                  }
                });
                Navigator.pop(context);
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  void _showLendingDialog(BuildContext context, AppLocalizations l10n, bool isPremium) {
    final lenderController = TextEditingController(text: _lendingInfo?.lender ?? '');
    final notesController = TextEditingController(text: _lendingInfo?.notes ?? '');
    DateTime? borrowedDate = _lendingInfo?.borrowedDate;
    DateTime? dueDate = _lendingInfo?.dueDate;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(l10n.lendingInfo),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(l10n.borrowedDate),
                subtitle: Text(borrowedDate != null
                    ? '${borrowedDate!.day}/${borrowedDate!.month}/${borrowedDate!.year}'
                    : l10n.optional),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: borrowedDate ?? DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) {
                    setDialogState(() => borrowedDate = date);
                  }
                },
              ),
              ListTile(
                title: Text(l10n.dueDate),
                subtitle: Text(dueDate != null
                    ? '${dueDate!.day}/${dueDate!.month}/${dueDate!.year}'
                    : l10n.optional),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: dueDate ?? DateTime.now().add(const Duration(days: 30)),
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (date != null) {
                    setDialogState(() => dueDate = date);
                  }
                },
              ),
              const SizedBox(height: 8),
              TextField(
                controller: lenderController,
                decoration: InputDecoration(
                  labelText: l10n.lender,
                  hintText: 'Library, Friend...',
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: notesController,
                decoration: InputDecoration(
                  labelText: l10n.notesOptional,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                setState(() {
                  if (lenderController.text.isEmpty && 
                      borrowedDate == null) {
                    _lendingInfo = null;
                  } else {
                    _lendingInfo = LendingInfo(
                      borrowedDate: borrowedDate,
                      dueDate: dueDate,
                      lender: lenderController.text.isEmpty ? null : lenderController.text,
                      notes: notesController.text.isEmpty ? null : notesController.text,
                    );
                  }
                });
                Navigator.pop(context);
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addBookAsFavorite(GoogleBook googleBook) async {
    final l10n = AppLocalizations.of(context)!;
    
    // Check if book already exists by ISBN or title+author
    final existingBooks = await ref.read(booksProvider.future);
    final existingBook = existingBooks.where((b) => 
      (googleBook.isbn != null && b.isbn == googleBook.isbn) ||
      (b.title.toLowerCase() == googleBook.title.toLowerCase() && 
       b.author.toLowerCase() == (googleBook.author ?? '').toLowerCase())
    ).firstOrNull;
    
    if (existingBook != null) {
      // Book exists, just toggle favorite
      if (!existingBook.isFavorite) {
        await ref.read(bookActionsProvider).toggleFavorite(existingBook.id!);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${googleBook.title} ${l10n.addToFavorites}'),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${googleBook.title} ${l10n.removeFromFavorites}'),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 2),
            ),
          );
        }
      }
      return;
    }
    
    String? imagePath;
    // Download cover image if available
    if (googleBook.thumbnailUrl != null) {
      try {
        final dio = Dio();
        final appDir = await getApplicationDocumentsDirectory();
        final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
        final savePath = '${appDir.path}/$fileName';
        await dio.download(googleBook.thumbnailUrl!, savePath);
        imagePath = savePath;
      } catch (e) {
        // Continue without image
      }
    }

    final book = BookModel(
      title: googleBook.title,
      author: googleBook.author ?? '',
      status: BookStatus.toRead,
      genre: _mapGenreFromAPI(googleBook.categories),
      imagePath: imagePath,
      isbn: googleBook.isbn,
      pageCount: googleBook.pageCount,
      description: googleBook.description,
      publishedDate: googleBook.publishedDate,
      publisher: googleBook.publisher,
      isFavorite: true,
    );

    await ref.read(bookActionsProvider).addBook(book);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${googleBook.title} ${l10n.addToFavorites}'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Widget _buildPlaceholderCover(bool isDark) {
    return Container(
      decoration: BoxDecoration(
        gradient: isDark ? AppTheme.darkCardGradient : AppTheme.heroGradient,
      ),
      child: Center(
        child: Icon(
          Icons.auto_stories_rounded,
          size: 32,
          color: Colors.white.withOpacity(0.9),
        ),
      ),
    );
  }

  Future<void> _saveAsFavorite() async {
    final l10n = AppLocalizations.of(context)!;
    
    // Check premium limit before adding book
    final canAdd = await PremiumLimits.checkAndShowPaywall(
      context: context,
      ref: ref,
      feature: PremiumFeature.addBook,
    );
    if (!canAdd) return;

    final tags = _tagsController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final book = BookModel(
      title: _titleController.text,
      author: _authorController.text,
      status: _status,
      startDate: _startDate,
      finishDate: _finishDate,
      tags: tags,
      genre: _genre,
      imagePath: _imagePath,
      isbn: _isbn,
      pageCount: _pageCount,
      description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
      publishedDate: _publishedDate,
      publisher: _publisherController.text.isEmpty ? null : _publisherController.text,
      purchaseInfo: _purchaseInfo,
      lendingInfo: _lendingInfo,
      isFavorite: true,
    );

    await ref.read(bookActionsProvider).addBook(book);
    
    setState(() => _isFavorite = true);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${book.title} ${l10n.addToFavorites}'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
      Navigator.pop(context);
    }
  }

  Future<void> _saveBook() async {
    final l10n = AppLocalizations.of(context)!;
    
    if (!_formKey.currentState!.validate()) {
      return;
    }
    
    // Check if book already exists
    final existingBook = await ref.read(bookActionsProvider).findExistingBook(
      isbn: _isbn,
      title: _titleController.text,
      author: _authorController.text,
    );
    
    if (existingBook != null && mounted) {
      // Book already exists - ask user if they want to change status
      final shouldChangeStatus = await _showExistingBookDialog(existingBook, l10n);
      if (shouldChangeStatus == true) {
        // Update the existing book's status
        final updatedBook = existingBook.copyWith(
          status: _status,
          startDate: _startDate ?? existingBook.startDate,
          finishDate: _finishDate ?? existingBook.finishDate,
        );
        await ref.read(bookActionsProvider).updateBook(updatedBook);
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.bookStatusUpdated),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
            ),
          );
          Navigator.pop(context);
        }
      }
      return;
    }
    
    // Check premium limit before adding book
    final canAdd = await PremiumLimits.checkAndShowPaywall(
      context: context,
      ref: ref,
      feature: PremiumFeature.addBook,
    );
    if (!canAdd) return;

    final tags = _tagsController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final book = BookModel(
      title: _titleController.text,
      author: _authorController.text,
      status: _status,
      startDate: _startDate,
      finishDate: _finishDate,
      tags: tags,
      genre: _genre,
      imagePath: _imagePath,
      isbn: _isbn,
      pageCount: _pageCount,
      description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
      publishedDate: _publishedDate,
      publisher: _publisherController.text.isEmpty ? null : _publisherController.text,
      purchaseInfo: _purchaseInfo,
      lendingInfo: _lendingInfo,
      isFavorite: _isFavorite,
    );

    await ref.read(bookActionsProvider).addBook(book);
    
    // Show interstitial ad after adding book (for free users)
    final isPremium = ref.read(premiumStatusProvider);
    if (!isPremium) {
      await AdService.instance.showInterstitialAd();
    }

    if (mounted) {
      // Show remaining book slots warning
      final remaining = await PremiumLimits.getRemainingBookSlots(ref);
      if (remaining > 0 && remaining <= 5) {
        PremiumLimits.showLimitWarning(context, remaining);
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.bookAddedSuccessfully),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
      Navigator.pop(context);
    }
  }
  
  Future<bool?> _showExistingBookDialog(BookModel existingBook, AppLocalizations l10n) {
    final statusText = _getStatusText(existingBook.status, l10n);
    final newStatusText = _getStatusText(_status, l10n);
    
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.bookAlreadyExists),
        content: Text(
          l10n.bookAlreadyExistsMessage(existingBook.title, statusText, newStatusText),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.changeStatus),
          ),
        ],
      ),
    );
  }
  
  String _getStatusText(BookStatus status, AppLocalizations l10n) {
    switch (status) {
      case BookStatus.toRead:
        return l10n.toRead;
      case BookStatus.reading:
        return l10n.reading;
      case BookStatus.finished:
        return l10n.finished;
      case BookStatus.abandoned:
        return l10n.abandoned;
    }
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onSearch;
  final bool isSearching;
  final VoidCallback onClose;
  final AppLocalizations l10n;

  const _SearchBar({
    required this.controller,
    required this.onSearch,
    required this.isSearching,
    required this.onClose,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      child: TextField(
        controller: controller,
        autofocus: true,
        decoration: InputDecoration(
          hintText: l10n.search,
          prefixIcon: isSearching
              ? const Padding(
                  padding: EdgeInsets.all(12),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : const Icon(Icons.search),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    controller.clear();
                    onClose();
                  },
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onChanged: (value) {
          if (!isSearching) {
            // Debounce search
            Future.delayed(const Duration(milliseconds: 500), () {
              if (controller.text == value) {
                onSearch(value);
              }
            });
          }
        },
        onSubmitted: onSearch,
      ),
    );
  }
}

class _BookSearchResultCard extends StatelessWidget {
  final GoogleBook book;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const _BookSearchResultCard({
    required this.book,
    required this.onTap,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Book cover
              if (book.thumbnailUrl != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    book.thumbnailUrl!,
                    width: 60,
                    height: 90,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildDefaultCover(context);
                    },
                  ),
                )
              else
                _buildDefaultCover(context),
              
              const SizedBox(width: 12),
              
              // Book info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      book.author ?? l10n.unknownAuthor,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (book.publishedDate != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        book.publishedDate!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.outline,
                            ),
                      ),
                    ],
                    if (book.pageCount != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        '${book.pageCount} ${l10n.pages}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.outline,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
              
              // Action buttons
              Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.favorite_border),
                    color: Colors.red,
                    onPressed: onFavorite,
                    tooltip: l10n.addToFavorites,
                    visualDensity: VisualDensity.compact,
                  ),
                  Icon(
                    Icons.add_circle_outline,
                    color: Theme.of(context).colorScheme.primary,
                    size: 24,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDefaultCover(BuildContext context) {
    return Container(
      width: 60,
      height: 90,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.primary.withOpacity(0.3),
            Theme.of(context).colorScheme.primary.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Icon(
        Icons.book,
        size: 32,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDark;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.space12,
          vertical: AppTheme.space10,
        ),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100,
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: AppTheme.space8),
            Text(
              label,
              style: AppTheme.labelMedium.copyWith(
                color: isDark ? AppTheme.white : AppTheme.warmGray900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpandableDescriptionCard extends StatefulWidget {
  final String description;
  final bool isDark;
  final AppLocalizations l10n;

  const _ExpandableDescriptionCard({
    required this.description,
    required this.isDark,
    required this.l10n,
  });

  @override
  State<_ExpandableDescriptionCard> createState() => _ExpandableDescriptionCardState();
}

class _ExpandableDescriptionCardState extends State<_ExpandableDescriptionCard> {
  bool _isExpanded = false;
  static const int _maxLines = 4;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: widget.isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: widget.isDark ? null : AppTheme.shadowSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.description_rounded,
                size: 20,
                color: widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
              ),
              const SizedBox(width: AppTheme.space8),
              Text(
                widget.l10n.description,
                style: AppTheme.titleSmall.copyWith(
                  color: widget.isDark ? AppTheme.white : AppTheme.warmGray900,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.space12),
          AnimatedCrossFade(
            firstChild: Text(
              widget.description,
              style: AppTheme.bodySmall.copyWith(
                color: widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                height: 1.5,
              ),
              maxLines: _maxLines,
              overflow: TextOverflow.ellipsis,
            ),
            secondChild: Text(
              widget.description,
              style: AppTheme.bodySmall.copyWith(
                color: widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                height: 1.5,
              ),
            ),
            crossFadeState: _isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
          if (widget.description.length > 200) ...[
            const SizedBox(height: AppTheme.space8),
            GestureDetector(
              onTap: () => setState(() => _isExpanded = !_isExpanded),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _isExpanded ? widget.l10n.showLess : widget.l10n.showMore,
                    style: AppTheme.labelMedium.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: AppTheme.space4),
                  Icon(
                    _isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                    color: Theme.of(context).colorScheme.primary,
                    size: 18,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
