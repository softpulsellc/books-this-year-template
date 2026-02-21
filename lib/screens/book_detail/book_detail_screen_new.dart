import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import '../../generated/l10n/app_localizations.dart';
import '../../data/models/book_model.dart';
import '../../data/models/note_model.dart';
import '../../providers/books_provider.dart';
import '../../providers/theme_provider.dart';
import '../../design_system/app_theme.dart';
import '../../widgets/components/book_cover.dart';
import '../../widgets/components/progress_ring.dart';
import '../../widgets/components/app_button.dart';

class BookDetailScreenNew extends ConsumerStatefulWidget {
  final int bookId;

  const BookDetailScreenNew({super.key, required this.bookId});

  @override
  ConsumerState<BookDetailScreenNew> createState() => _BookDetailScreenNewState();
}

class _BookDetailScreenNewState extends ConsumerState<BookDetailScreenNew>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isEditing = false;

  // Edit controllers
  late TextEditingController _titleController;
  late TextEditingController _authorController;
  late TextEditingController _tagsController;
  late TextEditingController _pageCountController;
  late TextEditingController _currentPageController;
  BookStatus? _editStatus;
  DateTime? _editStartDate;
  DateTime? _editFinishDate;
  String? _editImagePath;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _titleController = TextEditingController();
    _authorController = TextEditingController();
    _tagsController = TextEditingController();
    _pageCountController = TextEditingController();
    _currentPageController = TextEditingController();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _titleController.dispose();
    _authorController.dispose();
    _tagsController.dispose();
    _pageCountController.dispose();
    _currentPageController.dispose();
    super.dispose();
  }

  void _initEditControllers(BookModel book) {
    _titleController.text = book.title;
    _authorController.text = book.author;
    _tagsController.text = book.tags.join(', ');
    _pageCountController.text = book.pageCount?.toString() ?? '';
    _currentPageController.text = book.currentPage?.toString() ?? '';
    _editStatus = book.status;
    _editStartDate = book.startDate;
    _editFinishDate = book.finishDate;
    _editImagePath = book.imagePath;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bookAsync = ref.watch(bookByIdProvider(widget.bookId));
    final notesAsync = ref.watch(notesForBookProvider(widget.bookId));

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
      body: bookAsync.when(
        data: (book) {
          if (book == null) {
            return Center(child: Text(l10n.noBooks));
          }

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Hero App Bar with Book Cover
              _buildHeroAppBar(context, book, l10n, isDark),

              // Content
              SliverToBoxAdapter(
                child: _isEditing
                    ? _buildEditForm(context, book, l10n, isDark)
                    : _buildBookDetails(context, book, notesAsync, l10n, isDark),
              ),
            ],
          );
        },
        loading: () => Center(
          child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary),
        ),
        error: (_, __) => Center(child: Text(l10n.noBooks)),
      ),
    );
  }

  Widget _buildHeroAppBar(BuildContext context, BookModel book, AppLocalizations l10n, bool isDark) {
    final progress = book.pageCount != null && book.pageCount! > 0
        ? ((book.currentPage ?? 0) / book.pageCount!).clamp(0.0, 1.0)
        : 0.0;

    return SliverAppBar(
      expandedHeight: 380,
      pinned: true,
      backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.white,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(AppTheme.space8),
          decoration: BoxDecoration(
            color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            boxShadow: AppTheme.shadowSm,
          ),
          child: Icon(
            Icons.arrow_back_rounded,
            color: isDark ? AppTheme.white : AppTheme.warmGray900,
            size: 20,
          ),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(AppTheme.space8),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              boxShadow: AppTheme.shadowSm,
            ),
            child: Icon(
              book.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: book.isFavorite ? AppTheme.error : (isDark ? AppTheme.white : AppTheme.warmGray900),
              size: 20,
            ),
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
            ref.read(bookActionsProvider).toggleFavorite(book.id!);
          },
        ),
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(AppTheme.space8),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              boxShadow: AppTheme.shadowSm,
            ),
            child: Icon(
              _isEditing ? Icons.close_rounded : Icons.edit_rounded,
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
              size: 20,
            ),
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
            if (!_isEditing) {
              _initEditControllers(book);
            }
            setState(() => _isEditing = !_isEditing);
          },
        ),
        PopupMenuButton<String>(
          icon: Container(
            padding: const EdgeInsets.all(AppTheme.space8),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              boxShadow: AppTheme.shadowSm,
            ),
            child: Icon(
              Icons.more_vert_rounded,
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
              size: 20,
            ),
          ),
          onSelected: (value) {
            if (value == 'delete') {
              _confirmDelete(context, book, l10n);
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete_rounded, color: AppTheme.error, size: 20),
                  const SizedBox(width: AppTheme.space12),
                  Text(l10n.delete, style: TextStyle(color: AppTheme.error)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(width: AppTheme.space8),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? [AppTheme.darkSurfaceElevated, AppTheme.darkBg]
                  : [AppTheme.warmGray100, AppTheme.cream],
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: AppTheme.space48),
                // Book Cover with Progress Ring
                Stack(
                  alignment: Alignment.center,
                  children: [
                    if (book.status == BookStatus.reading && book.pageCount != null)
                      ProgressRing(
                        progress: progress,
                        size: 180,
                        strokeWidth: 6,
                        showPercentage: false,
                      ),
                    BookCover(
                      imagePath: book.imagePath,
                      title: book.title,
                      size: BookCoverSize.xLarge,
                      heroTag: 'book_cover_${book.id}',
                    ),
                  ],
                ).animate().fadeIn(duration: 500.ms).scale(begin: const Offset(0.9, 0.9)),
                const SizedBox(height: AppTheme.space16),
                // Progress percentage for reading books
                if (book.status == BookStatus.reading && book.pageCount != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.space16,
                      vertical: AppTheme.space8,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                    ),
                    child: Text(
                      l10n.percentCompleted((progress * 100).round()),
                      style: AppTheme.labelMedium.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.2, end: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBookDetails(
    BuildContext context,
    BookModel book,
    AsyncValue<List<NoteModel>> notesAsync,
    AppLocalizations l10n,
    bool isDark,
  ) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and Author
          Text(
            book.title,
            style: AppTheme.headlineMedium.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
          ).animate().fadeIn(duration: 400.ms),
          const SizedBox(height: AppTheme.space8),
          Text(
            book.author,
            style: AppTheme.bodyLarge.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
            ),
          ).animate(delay: 100.ms).fadeIn(duration: 400.ms),

          const SizedBox(height: AppTheme.space20),

          // Status Badge and Quick Actions
          Row(
            children: [
              _StatusBadge(status: book.status, l10n: l10n),
              const Spacer(),
              if (book.status == BookStatus.reading)
                AppButton(
                  label: l10n.markAsRead,
                  icon: Icons.check_circle_rounded,
                  size: AppButtonSize.small,
                  variant: AppButtonVariant.filled,
                  color: AppTheme.success,
                  onPressed: () => _showMarkAsReadDialog(book, l10n),
                ),
            ],
          ).animate(delay: 150.ms).fadeIn(duration: 400.ms),

          const SizedBox(height: AppTheme.space24),

          // Reading Progress (for reading books)
          if (book.status == BookStatus.reading && book.pageCount != null)
            _buildProgressSection(context, book, l10n, isDark),

          // Info Cards
          _buildInfoSection(context, book, l10n, isDark),

          // Tags
          if (book.tags.isNotEmpty) ...[
            const SizedBox(height: AppTheme.space24),
            _buildTagsSection(context, book, l10n, isDark),
          ],

          // Notes Section
          const SizedBox(height: AppTheme.space24),
          _buildNotesSection(context, book, notesAsync, l10n, isDark),

          const SizedBox(height: AppTheme.space40),
        ],
      ),
    );
  }

  Widget _buildProgressSection(BuildContext context, BookModel book, AppLocalizations l10n, bool isDark) {
    final progress = (book.currentPage ?? 0) / book.pageCount!;
    final themePreset = ref.watch(themePresetProvider);

    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      margin: const EdgeInsets.only(bottom: AppTheme.space24),
      decoration: BoxDecoration(
        gradient: themePreset.heroGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: AppTheme.shadowLg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.readingProgress,
                style: AppTheme.titleMedium.copyWith(color: Colors.white),
              ),
              Text(
                '${book.currentPage ?? 0} / ${book.pageCount} ${l10n.pages}',
                style: AppTheme.titleMedium.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.space16),
          LinearProgressBar(
            progress: progress,
            height: 10,
            backgroundColor: Colors.white.withOpacity(0.2),
          ),
          const SizedBox(height: AppTheme.space16),
          // Quick page update buttons
          Row(
            children: [
              _QuickPageBtn(label: '-10', onTap: () => _updatePage(book, -10)),
              const SizedBox(width: AppTheme.space6),
              _QuickPageBtn(label: '-1', onTap: () => _updatePage(book, -1)),
              const SizedBox(width: AppTheme.space6),
              _QuickPageBtn(label: '+1', onTap: () => _updatePage(book, 1), isPrimary: true),
              const SizedBox(width: AppTheme.space6),
              _QuickPageBtn(label: '+10', onTap: () => _updatePage(book, 10), isPrimary: true),
            ],
          ),
          const SizedBox(height: AppTheme.space12),
          // Manual page input button
          GestureDetector(
            onTap: () => _showPageDialog(book, l10n),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.space16,
                vertical: AppTheme.space10,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.edit_rounded, color: AppTheme.secondary, size: 18),
                  const SizedBox(width: AppTheme.space8),
                  Text(
                    l10n.currentPage,
                    style: AppTheme.labelMedium.copyWith(
                      color: AppTheme.secondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate(delay: 200.ms).fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildInfoSection(BuildContext context, BookModel book, AppLocalizations l10n, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        children: [
          if (book.startDate != null)
            _InfoRow(
              icon: Icons.play_circle_rounded,
              label: l10n.startDate,
              value: _formatDate(book.startDate!),
              isDark: isDark,
            ),
          if (book.finishDate != null) ...[
            if (book.startDate != null) const Divider(height: AppTheme.space24),
            _InfoRow(
              icon: Icons.check_circle_rounded,
              label: l10n.finishDate,
              value: _formatDate(book.finishDate!),
              isDark: isDark,
            ),
          ],
          if (book.startDate != null && book.status == BookStatus.reading) ...[
            const Divider(height: AppTheme.space24),
            _InfoRow(
              icon: Icons.timer_rounded,
              label: l10n.daysReading,
              value: l10n.days(DateTime.now().difference(book.startDate!).inDays),
              isDark: isDark,
            ),
          ],
          if (book.startDate != null && book.finishDate != null) ...[
            const Divider(height: AppTheme.space24),
            _InfoRow(
              icon: Icons.timer_rounded,
              label: l10n.daysReading,
              value: l10n.days(book.finishDate!.difference(book.startDate!).inDays),
              isDark: isDark,
            ),
          ],
          if (book.pageCount != null) ...[
            const Divider(height: AppTheme.space24),
            _InfoRow(
              icon: Icons.menu_book_rounded,
              label: l10n.pages,
              value: '${book.pageCount}',
              isDark: isDark,
            ),
          ],
        ],
      ),
    ).animate(delay: 250.ms).fadeIn(duration: 400.ms);
  }

  Widget _buildTagsSection(BuildContext context, BookModel book, AppLocalizations l10n, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.tags,
          style: AppTheme.titleMedium.copyWith(
            color: isDark ? AppTheme.white : AppTheme.warmGray900,
          ),
        ),
        const SizedBox(height: AppTheme.space12),
        Wrap(
          spacing: AppTheme.space8,
          runSpacing: AppTheme.space8,
          children: book.tags.map((tag) {
            return Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.space12,
                vertical: AppTheme.space8,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusChip),
              ),
              child: Text(
                tag,
                style: AppTheme.labelMedium.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    ).animate(delay: 300.ms).fadeIn(duration: 400.ms);
  }

  Widget _buildNotesSection(
    BuildContext context,
    BookModel book,
    AsyncValue<List<NoteModel>> notesAsync,
    AppLocalizations l10n,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.notes,
              style: AppTheme.titleMedium.copyWith(
                color: isDark ? AppTheme.white : AppTheme.warmGray900,
              ),
            ),
            IconButton(
              icon: Container(
                padding: const EdgeInsets.all(AppTheme.space8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: Icon(
                  Icons.add_rounded,
                  color: Theme.of(context).colorScheme.primary,
                  size: 20,
                ),
              ),
              onPressed: () => _addNote(context, book, l10n),
            ),
          ],
        ),
        const SizedBox(height: AppTheme.space12),
        notesAsync.when(
          data: (notes) {
            if (notes.isEmpty) {
              return Container(
                padding: const EdgeInsets.all(AppTheme.space24),
                decoration: BoxDecoration(
                  color: isDark ? AppTheme.darkSurface : AppTheme.white,
                  borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                  border: Border.all(
                    color: isDark ? AppTheme.warmGray700 : AppTheme.warmGray200,
                    style: BorderStyle.solid,
                  ),
                ),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.note_add_rounded,
                        size: 40,
                        color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
                      ),
                      const SizedBox(height: AppTheme.space12),
                      Text(
                        l10n.addNote,
                        style: AppTheme.bodyMedium.copyWith(
                          color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return Column(
              children: notes.map((note) => _NoteCard(
                note: note,
                onDelete: () => _deleteNote(note.id!, note.bookId),
                isDark: isDark,
              )).toList(),
            );
          },
          loading: () => Center(
            child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary),
          ),
          error: (_, __) => const SizedBox.shrink(),
        ),
      ],
    ).animate(delay: 350.ms).fadeIn(duration: 400.ms);
  }

  Widget _buildEditForm(BuildContext context, BookModel book, AppLocalizations l10n, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.editBook,
            style: AppTheme.headlineSmall.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
          ),
          const SizedBox(height: AppTheme.space24),

          // Cover Image Section
          _buildCoverImageSection(context, l10n, isDark),
          const SizedBox(height: AppTheme.space24),

          // Title
          _buildTextField(
            controller: _titleController,
            label: l10n.bookTitle,
            isDark: isDark,
          ),
          const SizedBox(height: AppTheme.space16),

          // Author
          _buildTextField(
            controller: _authorController,
            label: l10n.author,
            isDark: isDark,
          ),
          const SizedBox(height: AppTheme.space16),

          // Page Count
          _buildTextField(
            controller: _pageCountController,
            label: l10n.pages,
            isDark: isDark,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppTheme.space16),

          // Current Page (only for reading status)
          if (_editStatus == BookStatus.reading) ...[
            _buildCurrentPageSection(book, l10n, isDark),
            const SizedBox(height: AppTheme.space16),
          ],

          // Status
          _buildStatusDropdown(l10n, isDark),
          const SizedBox(height: AppTheme.space16),

          // Start Date
          _buildDatePicker(
            label: l10n.startDate,
            value: _editStartDate,
            onTap: () => _selectDate(true),
            isDark: isDark,
          ),
          const SizedBox(height: AppTheme.space16),

          // Finish Date
          _buildDatePicker(
            label: l10n.finishDate,
            value: _editFinishDate,
            onTap: () => _selectDate(false),
            isDark: isDark,
          ),
          const SizedBox(height: AppTheme.space16),

          // Tags
          _buildTextField(
            controller: _tagsController,
            label: l10n.tags,
            hint: l10n.tagsHint,
            isDark: isDark,
          ),
          const SizedBox(height: AppTheme.space32),

          // Save/Cancel buttons
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: l10n.cancel,
                  variant: AppButtonVariant.outlined,
                  onPressed: () => setState(() => _isEditing = false),
                ),
              ),
              const SizedBox(width: AppTheme.space16),
              Expanded(
                child: AppButton(
                  label: l10n.save,
                  variant: AppButtonVariant.gradient,
                  onPressed: () => _saveBook(book),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppTheme.space40),
        ],
      ),
    );
  }

  Widget _buildCoverImageSection(BuildContext context, AppLocalizations l10n, bool isDark) {
    return Container(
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
            'Kapak Fotoğrafı',
            style: AppTheme.labelMedium.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
            ),
          ),
          const SizedBox(height: AppTheme.space12),
          Row(
            children: [
              // Current cover preview
              Container(
                width: 80,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  child: _editImagePath != null && _editImagePath!.isNotEmpty
                      ? Image.file(
                          File(_editImagePath!),
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _buildPlaceholderCover(context, isDark),
                        )
                      : _buildPlaceholderCover(context, isDark),
                ),
              ),
              const SizedBox(width: AppTheme.space16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppButton(
                      label: l10n.gallery,
                      icon: Icons.photo_library_rounded,
                      variant: AppButtonVariant.outlined,
                      size: AppButtonSize.small,
                      isFullWidth: true,
                      onPressed: () => _pickCoverImage(ImageSource.gallery),
                    ),
                    const SizedBox(height: AppTheme.space8),
                    AppButton(
                      label: l10n.camera,
                      icon: Icons.camera_alt_rounded,
                      variant: AppButtonVariant.outlined,
                      size: AppButtonSize.small,
                      isFullWidth: true,
                      onPressed: () => _pickCoverImage(ImageSource.camera),
                    ),
                    if (_editImagePath != null && _editImagePath!.isNotEmpty) ...[
                      const SizedBox(height: AppTheme.space8),
                      GestureDetector(
                        onTap: () => setState(() => _editImagePath = null),
                        child: Text(
                          l10n.removeCoverPhoto,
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
    );
  }

  Widget _buildPlaceholderCover(BuildContext context, bool isDark) {
    final themePreset = ref.watch(themePresetProvider);
    
    return Container(
      decoration: BoxDecoration(
        gradient: isDark ? AppTheme.darkCardGradient : themePreset.heroGradient,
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

  Future<void> _pickCoverImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      final appDir = await getApplicationDocumentsDirectory();
      final fileName = '${DateTime.now().millisecondsSinceEpoch}${path.extension(pickedFile.path)}';
      final savedImage = await File(pickedFile.path).copy('${appDir.path}/$fileName');
      setState(() => _editImagePath = savedImage.path);
    }
  }

  Widget _buildCurrentPageSection(BookModel book, AppLocalizations l10n, bool isDark) {
    final pageCount = int.tryParse(_pageCountController.text) ?? book.pageCount ?? 0;
    final currentPage = int.tryParse(_currentPageController.text) ?? 0;
    final progress = pageCount > 0 ? (currentPage / pageCount).clamp(0.0, 1.0) : 0.0;

    return Container(
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: isDark ? null : AppTheme.shadowSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.currentPage,
                style: AppTheme.labelMedium.copyWith(
                  color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                ),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: AppTheme.labelMedium.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.space12),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.radiusFull),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: isDark ? AppTheme.warmGray700 : AppTheme.warmGray200,
              valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.primary),
            ),
          ),
          const SizedBox(height: AppTheme.space16),
          // Page input with buttons
          Row(
            children: [
              // Decrease buttons
              _EditPageButton(
                label: '-10',
                onTap: () {
                  final current = int.tryParse(_currentPageController.text) ?? 0;
                  final newValue = (current - 10).clamp(0, pageCount);
                  setState(() => _currentPageController.text = newValue.toString());
                },
                isDark: isDark,
              ),
              const SizedBox(width: AppTheme.space8),
              _EditPageButton(
                label: '-1',
                onTap: () {
                  final current = int.tryParse(_currentPageController.text) ?? 0;
                  final newValue = (current - 1).clamp(0, pageCount);
                  setState(() => _currentPageController.text = newValue.toString());
                },
                isDark: isDark,
              ),
              const SizedBox(width: AppTheme.space12),
              // Page input
              Expanded(
                child: TextField(
                  controller: _currentPageController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: AppTheme.titleMedium.copyWith(
                    color: isDark ? AppTheme.white : AppTheme.warmGray900,
                  ),
                  decoration: InputDecoration(
                    suffixText: '/ $pageCount',
                    filled: true,
                    fillColor: isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    final parsed = int.tryParse(value);
                    if (parsed != null) {
                      final clamped = parsed.clamp(0, pageCount);
                      if (clamped != parsed) {
                        _currentPageController.text = clamped.toString();
                      }
                    }
                    setState(() {});
                  },
                ),
              ),
              const SizedBox(width: AppTheme.space12),
              // Increase buttons
              _EditPageButton(
                label: '+1',
                onTap: () {
                  final current = int.tryParse(_currentPageController.text) ?? 0;
                  final newValue = (current + 1).clamp(0, pageCount);
                  setState(() => _currentPageController.text = newValue.toString());
                },
                isDark: isDark,
                isPrimary: true,
              ),
              const SizedBox(width: AppTheme.space8),
              _EditPageButton(
                label: '+10',
                onTap: () {
                  final current = int.tryParse(_currentPageController.text) ?? 0;
                  final newValue = (current + 10).clamp(0, pageCount);
                  setState(() => _currentPageController.text = newValue.toString());
                },
                isDark: isDark,
                isPrimary: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    required bool isDark,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: AppTheme.bodyMedium.copyWith(
        color: isDark ? AppTheme.white : AppTheme.warmGray900,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: isDark ? AppTheme.darkSurface : AppTheme.white,
      ),
    );
  }

  Widget _buildStatusDropdown(AppLocalizations l10n, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.space16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusInput),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<BookStatus>(
          value: _editStatus,
          isExpanded: true,
          dropdownColor: isDark ? AppTheme.darkSurface : AppTheme.white,
          items: [
            DropdownMenuItem(value: BookStatus.toRead, child: Text(l10n.toRead)),
            DropdownMenuItem(value: BookStatus.reading, child: Text(l10n.reading)),
            DropdownMenuItem(value: BookStatus.finished, child: Text(l10n.finished)),
            DropdownMenuItem(value: BookStatus.abandoned, child: Text(l10n.abandoned)),
          ],
          onChanged: (value) {
            if (value != null) setState(() => _editStatus = value);
          },
        ),
      ),
    );
  }

  Widget _buildDatePicker({
    required String label,
    required DateTime? value,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space16),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurface : AppTheme.white,
          borderRadius: BorderRadius.circular(AppTheme.radiusInput),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTheme.labelSmall.copyWith(
                      color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
                    ),
                  ),
                  const SizedBox(height: AppTheme.space4),
                  Text(
                    value != null ? _formatDate(value) : '-',
                    style: AppTheme.bodyMedium.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.calendar_today_rounded,
              color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  // Helper methods
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _updatePage(BookModel book, int delta) async {
    HapticFeedback.lightImpact();
    final newPage = ((book.currentPage ?? 0) + delta).clamp(0, book.pageCount ?? 0);
    final updatedBook = book.copyWith(
      currentPage: newPage,
      updatedAt: DateTime.now(),
    );
    await ref.read(bookActionsProvider).updateBook(updatedBook);
    // Invalidate provider to refresh UI immediately
    ref.invalidate(bookByIdProvider(book.id!));
  }

  void _showPageDialog(BookModel book, AppLocalizations l10n) {
    final controller = TextEditingController(text: (book.currentPage ?? 0).toString());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
        ),
        title: Text(l10n.currentPage),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: InputDecoration(
            hintText: '0 - ${book.pageCount}',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () async {
              final newPage = int.tryParse(controller.text) ?? 0;
              final clampedPage = newPage.clamp(0, book.pageCount ?? 0);
              final updatedBook = book.copyWith(
                currentPage: clampedPage,
                updatedAt: DateTime.now(),
              );
              await ref.read(bookActionsProvider).updateBook(updatedBook);
              ref.invalidate(bookByIdProvider(book.id!));
              Navigator.pop(context);
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }

  void _showMarkAsReadDialog(BookModel book, AppLocalizations l10n) {
    DateTime finishDate = DateTime.now();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
          ),
          title: Text(l10n.markAsRead),
          content: GestureDetector(
            onTap: () async {
              final date = await showDatePicker(
                context: context,
                initialDate: finishDate,
                firstDate: book.startDate ?? DateTime(2000),
                lastDate: DateTime.now(),
              );
              if (date != null) {
                setDialogState(() => finishDate = date);
              }
            },
            child: Container(
              padding: const EdgeInsets.all(AppTheme.space16),
              decoration: BoxDecoration(
                color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today_rounded, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: AppTheme.space12),
                  Text(
                    _formatDate(finishDate),
                    style: AppTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                final updatedBook = book.copyWith(
                  status: BookStatus.finished,
                  finishDate: finishDate,
                  currentPage: book.pageCount,
                  updatedAt: DateTime.now(),
                );
                ref.read(bookActionsProvider).updateBook(updatedBook);
                Navigator.pop(context);
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(bool isStartDate) async {
    final date = await showDatePicker(
      context: context,
      initialDate: (isStartDate ? _editStartDate : _editFinishDate) ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() {
        if (isStartDate) {
          _editStartDate = date;
        } else {
          _editFinishDate = date;
        }
      });
    }
  }

  void _saveBook(BookModel book) {
    final tags = _tagsController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final updatedBook = book.copyWith(
      title: _titleController.text,
      author: _authorController.text,
      pageCount: int.tryParse(_pageCountController.text),
      currentPage: int.tryParse(_currentPageController.text),
      status: _editStatus ?? book.status,
      startDate: _editStartDate,
      finishDate: _editFinishDate,
      tags: tags,
      imagePath: _editImagePath,
      updatedAt: DateTime.now(),
    );

    ref.read(bookActionsProvider).updateBook(updatedBook);
    setState(() => _isEditing = false);
  }

  void _confirmDelete(BuildContext context, BookModel book, AppLocalizations l10n) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
        ),
        title: Text(l10n.delete),
        content: Text(l10n.confirmDelete),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.no),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppTheme.error),
            onPressed: () {
              ref.read(bookActionsProvider).deleteBook(widget.bookId);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text(l10n.yes),
          ),
        ],
      ),
    );
  }

  void _addNote(BuildContext context, BookModel book, AppLocalizations l10n) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusBottomSheet),
        ),
      ),
      builder: (context) => _AddNoteSheet(
        book: book,
        l10n: l10n,
        isDark: isDark,
        onSave: (text, imagePath) {
          if (text.isNotEmpty || imagePath != null) {
            final note = NoteModel(
              bookId: book.id!,
              text: text,
              imagePath: imagePath,
              createdAt: DateTime.now(),
            );
            ref.read(bookActionsProvider).addNote(note);
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  void _deleteNote(int noteId, int bookId) {
    ref.read(bookActionsProvider).deleteNote(noteId, bookId);
  }
}

class _AddNoteSheet extends StatefulWidget {
  final BookModel book;
  final AppLocalizations l10n;
  final bool isDark;
  final Function(String text, String? imagePath) onSave;

  const _AddNoteSheet({
    required this.book,
    required this.l10n,
    required this.isDark,
    required this.onSave,
  });

  @override
  State<_AddNoteSheet> createState() => _AddNoteSheetState();
}

class _AddNoteSheetState extends State<_AddNoteSheet> {
  final _controller = TextEditingController();
  String? _imagePath;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: widget.isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.space20),
              Text(
                widget.l10n.addNote,
                style: AppTheme.titleLarge.copyWith(
                  color: widget.isDark ? AppTheme.white : AppTheme.warmGray900,
                ),
              ),
              const SizedBox(height: AppTheme.space16),
              TextField(
                controller: _controller,
                maxLines: 5,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: widget.l10n.notes,
                  filled: true,
                  fillColor: widget.isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100,
                ),
              ),
              const SizedBox(height: AppTheme.space16),
              if (_imagePath != null)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      child: Image.file(
                        File(_imagePath!),
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () => setState(() => _imagePath = null),
                        child: Container(
                          padding: const EdgeInsets.all(AppTheme.space6),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                          ),
                          child: const Icon(Icons.close, color: Colors.white, size: 18),
                        ),
                      ),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: widget.l10n.camera,
                        icon: Icons.camera_alt_rounded,
                        variant: AppButtonVariant.outlined,
                        size: AppButtonSize.small,
                        onPressed: () async {
                          try {
                            final picker = ImagePicker();
                            final pickedFile = await picker.pickImage(
                              source: ImageSource.camera,
                              imageQuality: 80,
                            );
                            if (pickedFile != null && mounted) {
                              final appDir = await getApplicationDocumentsDirectory();
                              final notesDir = Directory('${appDir.path}/notes');
                              if (!await notesDir.exists()) {
                                await notesDir.create(recursive: true);
                              }
                              final fileName = 'note_${DateTime.now().millisecondsSinceEpoch}${path.extension(pickedFile.path)}';
                              final savedImage = await File(pickedFile.path).copy('${notesDir.path}/$fileName');
                              if (mounted) {
                                setState(() => _imagePath = savedImage.path);
                              }
                            }
                          } catch (e) {
                            debugPrint('Camera error: $e');
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: AppTheme.space12),
                    Expanded(
                      child: AppButton(
                        label: widget.l10n.gallery,
                        icon: Icons.photo_library_rounded,
                        variant: AppButtonVariant.outlined,
                        size: AppButtonSize.small,
                        onPressed: () async {
                          try {
                            final picker = ImagePicker();
                            final pickedFile = await picker.pickImage(
                              source: ImageSource.gallery,
                              imageQuality: 80,
                            );
                            if (pickedFile != null && mounted) {
                              final appDir = await getApplicationDocumentsDirectory();
                              final notesDir = Directory('${appDir.path}/notes');
                              if (!await notesDir.exists()) {
                                await notesDir.create(recursive: true);
                              }
                              final fileName = 'note_${DateTime.now().millisecondsSinceEpoch}${path.extension(pickedFile.path)}';
                              final savedImage = await File(pickedFile.path).copy('${notesDir.path}/$fileName');
                              if (mounted) {
                                setState(() => _imagePath = savedImage.path);
                              }
                            }
                          } catch (e) {
                            debugPrint('Gallery error: $e');
                          }
                        },
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: AppTheme.space20),
              AppButton(
                label: widget.l10n.save,
                variant: AppButtonVariant.gradient,
                isFullWidth: true,
                onPressed: () => widget.onSave(_controller.text, _imagePath),
              ),
            ],
          ),
        );
  }
}

class _StatusBadge extends StatelessWidget {
  final BookStatus status;
  final AppLocalizations l10n;

  const _StatusBadge({required this.status, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final (color, text) = switch (status) {
      BookStatus.toRead => (AppTheme.statusToRead, l10n.toRead),
      BookStatus.reading => (AppTheme.statusReading, l10n.reading),
      BookStatus.finished => (AppTheme.statusFinished, l10n.finished),
      BookStatus.abandoned => (AppTheme.statusAbandoned, l10n.abandoned),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.space14,
        vertical: AppTheme.space8,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppTheme.radiusChip),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppTheme.space8),
          Text(
            text,
            style: AppTheme.labelMedium.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isDark;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(AppTheme.space10),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          ),
          child: Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        ),
        const SizedBox(width: AppTheme.space16),
        Expanded(
          child: Text(
            label,
            style: AppTheme.bodyMedium.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
            ),
          ),
        ),
        Text(
          value,
          style: AppTheme.titleSmall.copyWith(
            color: isDark ? AppTheme.white : AppTheme.warmGray900,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _QuickPageBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;
  final IconData? icon;

  const _QuickPageBtn({
    required this.label,
    required this.onTap,
    this.isPrimary = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.space14,
          vertical: AppTheme.space10,
        ),
        decoration: BoxDecoration(
          color: isPrimary ? Colors.white : Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: isPrimary ? AppTheme.secondary : Colors.white),
              const SizedBox(width: AppTheme.space4),
            ],
            Text(
              label,
              style: AppTheme.labelMedium.copyWith(
                color: isPrimary ? AppTheme.secondary : Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditPageButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isDark;
  final bool isPrimary;

  const _EditPageButton({
    required this.label,
    required this.onTap,
    required this.isDark,
    this.isPrimary = false,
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
          color: isPrimary 
              ? Theme.of(context).colorScheme.primary 
              : (isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray200),
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        ),
        child: Text(
          label,
          style: AppTheme.labelMedium.copyWith(
            color: isPrimary 
                ? Colors.white 
                : (isDark ? AppTheme.warmGray300 : AppTheme.warmGray700),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _NoteCard extends StatelessWidget {
  final NoteModel note;
  final VoidCallback onDelete;
  final bool isDark;

  const _NoteCard({
    required this.note,
    required this.onDelete,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hasImage = note.imagePath != null && note.imagePath!.isNotEmpty;
    final hasText = note.text.isNotEmpty;
    
    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.space12),
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: isDark ? null : AppTheme.shadowSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                hasImage && !hasText ? Icons.photo_rounded : Icons.note_rounded,
                size: 16,
                color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
              ),
              const SizedBox(width: AppTheme.space8),
              Text(
                _formatDate(note.createdAt),
                style: AppTheme.labelSmall.copyWith(
                  color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: onDelete,
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 18,
                  color: AppTheme.error,
                ),
              ),
            ],
          ),
          if (hasText) ...[
            const SizedBox(height: AppTheme.space12),
            Text(
              note.text,
              style: AppTheme.bodyMedium.copyWith(
                color: isDark ? AppTheme.warmGray200 : AppTheme.warmGray800,
              ),
            ),
          ],
          if (hasImage) ...[
            const SizedBox(height: AppTheme.space12),
            GestureDetector(
              onTap: () => _showFullImage(context, note.imagePath!),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                child: Image.file(
                  File(note.imagePath!),
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100,
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.broken_image_rounded,
                            color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray400,
                            size: 32,
                          ),
                          const SizedBox(height: AppTheme.space8),
                          Text(
                            'Görsel yüklenemedi',
                            style: AppTheme.labelSmall.copyWith(
                              color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
  
  void _showFullImage(BuildContext context, String imagePath) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                child: Image.file(
                  File(imagePath),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Container(
                  padding: const EdgeInsets.all(AppTheme.space8),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}
