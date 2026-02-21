import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../generated/l10n/app_localizations.dart';
import '../../providers/books_provider.dart';
import '../../data/models/book_model.dart';
import '../../design_system/app_theme.dart';
import '../../widgets/components/book_card.dart';
import '../../widgets/components/book_cover.dart';
import '../../widgets/components/section_header.dart';
import '../add_book_options_screen.dart';
import '../book_detail/book_detail_screen_new.dart';

enum LibraryFilter { all, reading, finished, toRead, abandoned }
enum LibrarySort { recent, title, author }

class LibraryScreenNew extends ConsumerStatefulWidget {
  const LibraryScreenNew({super.key});

  @override
  ConsumerState<LibraryScreenNew> createState() => _LibraryScreenNewState();
}

class _LibraryScreenNewState extends ConsumerState<LibraryScreenNew> {
  final TextEditingController _searchController = TextEditingController();
  LibraryFilter _currentFilter = LibraryFilter.all;
  LibrarySort _currentSort = LibrarySort.recent;
  bool _isGridView = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final booksAsync = ref.watch(searchBooksProvider(_searchController.text));

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          // App Bar with Search
          SliverAppBar(
            expandedHeight: 140,
            floating: true,
            pinned: true,
            backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.library,
                        style: AppTheme.headlineMedium.copyWith(
                          color: isDark ? AppTheme.white : AppTheme.warmGray900,
                        ),
                      ),
                      const SizedBox(height: AppTheme.space16),
                      _buildSearchBar(context, l10n, isDark),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Filters
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Column(
                children: [
                  _buildFilterChips(context, l10n, isDark),
                  const SizedBox(height: AppTheme.space12),
                  _buildSortAndViewToggle(context, l10n, isDark),
                ],
              ),
            ),
          ),

          // Books List/Grid
          booksAsync.when(
            data: (books) {
              final filteredBooks = _filterBooks(books);
              final sortedBooks = _sortBooks(filteredBooks);

              if (sortedBooks.isEmpty) {
                return SliverFillRemaining(
                  child: _buildEmptyState(context, l10n, isDark),
                );
              }

              if (_isGridView) {
                return _buildGridView(sortedBooks, isDark);
              } else {
                return _buildListView(sortedBooks, isDark, l10n);
              }
            },
            loading: () => SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary),
              ),
            ),
            error: (_, __) => SliverFillRemaining(
              child: Center(
                child: Text(
                  l10n.noBooks,
                  style: AppTheme.bodyMedium.copyWith(color: AppTheme.warmGray500),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFAB(context, l10n),
    );
  }

  Widget _buildSearchBar(BuildContext context, AppLocalizations l10n, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: isDark ? null : AppTheme.shadowSm,
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() {}),
        style: AppTheme.bodyMedium.copyWith(
          color: isDark ? AppTheme.white : AppTheme.warmGray900,
        ),
        decoration: InputDecoration(
          hintText: 'Kitap ara...',
          hintStyle: AppTheme.bodyMedium.copyWith(
            color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: Icon(
                    Icons.close_rounded,
                    color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {});
                  },
                )
              : null,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppTheme.space16,
            vertical: AppTheme.space14,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context, AppLocalizations l10n, bool isDark) {
    final filters = [
      (LibraryFilter.all, l10n.all, Icons.apps_rounded),
      (LibraryFilter.reading, l10n.reading, Icons.auto_stories_rounded),
      (LibraryFilter.finished, l10n.finished, Icons.check_circle_rounded),
      (LibraryFilter.toRead, l10n.toRead, Icons.bookmark_rounded),
      (LibraryFilter.abandoned, l10n.abandoned, Icons.cancel_rounded),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: filters.map((filter) {
          final isSelected = _currentFilter == filter.$1;
          return Padding(
            padding: const EdgeInsets.only(right: AppTheme.space8),
            child: GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                setState(() => _currentFilter = filter.$1);
              },
              child: AnimatedContainer(
                duration: AppTheme.durationFast,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.space16,
                  vertical: AppTheme.space10,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : (isDark ? AppTheme.darkSurface : AppTheme.white),
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  boxShadow: isSelected ? AppTheme.shadowPrimary : (isDark ? null : AppTheme.shadowSm),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      filter.$3,
                      size: 18,
                      color: isSelected
                          ? Colors.white
                          : (isDark ? AppTheme.warmGray400 : AppTheme.warmGray600),
                    ),
                    const SizedBox(width: AppTheme.space8),
                    Text(
                      filter.$2,
                      style: AppTheme.labelMedium.copyWith(
                        color: isSelected
                            ? Colors.white
                            : (isDark ? AppTheme.warmGray300 : AppTheme.warmGray700),
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSortAndViewToggle(BuildContext context, AppLocalizations l10n, bool isDark) {
    return Row(
      children: [
        // Sort dropdown
        GestureDetector(
          onTap: () => _showSortOptions(context, l10n, isDark),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.space12,
              vertical: AppTheme.space8,
            ),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkSurface : AppTheme.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              boxShadow: isDark ? null : AppTheme.shadowSm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.sort_rounded,
                  size: 18,
                  color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                ),
                const SizedBox(width: AppTheme.space8),
                Text(
                  _getSortLabel(l10n),
                  style: AppTheme.labelSmall.copyWith(
                    color: isDark ? AppTheme.warmGray300 : AppTheme.warmGray700,
                  ),
                ),
                const SizedBox(width: AppTheme.space4),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 18,
                  color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        // View toggle
        Container(
          decoration: BoxDecoration(
            color: isDark ? AppTheme.darkSurface : AppTheme.white,
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            boxShadow: isDark ? null : AppTheme.shadowSm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ViewToggleButton(
                icon: Icons.view_list_rounded,
                isSelected: !_isGridView,
                onTap: () {
                  HapticFeedback.lightImpact();
                  setState(() => _isGridView = false);
                },
                isDark: isDark,
              ),
              _ViewToggleButton(
                icon: Icons.grid_view_rounded,
                isSelected: _isGridView,
                onTap: () {
                  HapticFeedback.lightImpact();
                  setState(() => _isGridView = true);
                },
                isDark: isDark,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildListView(List<BookModel> books, bool isDark, AppLocalizations l10n) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final book = books[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: AppTheme.space12),
              child: BookCard(
                book: book,
                onTap: () => _navigateToBookDetail(book.id!),
                onFavoriteToggle: () => _toggleFavorite(book.id!),
              ),
            );
          },
          childCount: books.length,
        ),
      ),
    );
  }

  Widget _buildGridView(List<BookModel> books, bool isDark) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.55,
          crossAxisSpacing: 12,
          mainAxisSpacing: 16,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final book = books[index];
            return GestureDetector(
              onTap: () => _navigateToBookDetail(book.id!),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: BookCover(
                      imagePath: book.imagePath,
                      title: book.title,
                      size: BookCoverSize.large,
                      heroTag: 'grid_${book.id}',
                    ),
                  ),
                  const SizedBox(height: AppTheme.space8),
                  Text(
                    book.title,
                    style: AppTheme.labelSmall.copyWith(
                      color: isDark ? AppTheme.white : AppTheme.warmGray900,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppTheme.space2),
                  Text(
                    book.author,
                    style: AppTheme.labelSmall.copyWith(
                      color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
                      fontSize: 10,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            );
          },
          childCount: books.length,
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n, bool isDark) {
    final isFiltered = _currentFilter != LibraryFilter.all || _searchController.text.isNotEmpty;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.space24),
              decoration: BoxDecoration(
                color: isDark 
                    ? AppTheme.darkSurfaceElevated 
                    : AppTheme.warmGray100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isFiltered ? Icons.search_off_rounded : Icons.library_books_rounded,
                size: 48,
                color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
              ),
            ),
            const SizedBox(height: AppTheme.space24),
            Text(
              isFiltered ? 'Sonuç bulunamadı' : l10n.noBooks,
              style: AppTheme.titleLarge.copyWith(
                color: isDark ? AppTheme.white : AppTheme.warmGray900,
              ),
            ),
            const SizedBox(height: AppTheme.space8),
            Text(
              isFiltered 
                  ? 'Farklı filtreler deneyin'
                  : l10n.noBooksDescription,
              style: AppTheme.bodyMedium.copyWith(
                color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
              ),
              textAlign: TextAlign.center,
            ),
            if (!isFiltered) ...[
              const SizedBox(height: AppTheme.space24),
              FilledButton.icon(
                onPressed: () => _navigateToAddBook(),
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.addBook),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFAB(BuildContext context, AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.heroGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusFull),
        boxShadow: AppTheme.shadowPrimary,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.mediumImpact();
            _navigateToAddBook();
          },
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          child: const Padding(
            padding: EdgeInsets.all(AppTheme.space16),
            child: Icon(Icons.add_rounded, color: Colors.white, size: 28),
          ),
        ),
      ),
    );
  }

  void _showSortOptions(BuildContext context, AppLocalizations l10n, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusBottomSheet),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.space20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: AppTheme.space20),
                Text(
                  l10n.sortBy,
                  style: AppTheme.titleLarge.copyWith(
                    color: isDark ? AppTheme.white : AppTheme.warmGray900,
                  ),
                ),
                const SizedBox(height: AppTheme.space16),
                _SortOption(
                  label: l10n.recentlyAddedSort,
                  isSelected: _currentSort == LibrarySort.recent,
                  onTap: () {
                    setState(() => _currentSort = LibrarySort.recent);
                    Navigator.pop(context);
                  },
                  isDark: isDark,
                ),
                _SortOption(
                  label: l10n.bookTitleSort,
                  isSelected: _currentSort == LibrarySort.title,
                  onTap: () {
                    setState(() => _currentSort = LibrarySort.title);
                    Navigator.pop(context);
                  },
                  isDark: isDark,
                ),
                _SortOption(
                  label: l10n.authorNameSort,
                  isSelected: _currentSort == LibrarySort.author,
                  onTap: () {
                    setState(() => _currentSort = LibrarySort.author);
                    Navigator.pop(context);
                  },
                  isDark: isDark,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<BookModel> _filterBooks(List<BookModel> books) {
    switch (_currentFilter) {
      case LibraryFilter.all:
        return books;
      case LibraryFilter.reading:
        return books.where((b) => b.status == BookStatus.reading).toList();
      case LibraryFilter.finished:
        return books.where((b) => b.status == BookStatus.finished).toList();
      case LibraryFilter.toRead:
        return books.where((b) => b.status == BookStatus.toRead).toList();
      case LibraryFilter.abandoned:
        return books.where((b) => b.status == BookStatus.abandoned).toList();
    }
  }

  List<BookModel> _sortBooks(List<BookModel> books) {
    final sorted = List<BookModel>.from(books);
    switch (_currentSort) {
      case LibrarySort.recent:
        sorted.sort((a, b) => (b.createdAt ?? DateTime.now()).compareTo(a.createdAt ?? DateTime.now()));
        break;
      case LibrarySort.title:
        sorted.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
        break;
      case LibrarySort.author:
        sorted.sort((a, b) => a.author.toLowerCase().compareTo(b.author.toLowerCase()));
        break;
    }
    return sorted;
  }

  String _getSortLabel(AppLocalizations l10n) {
    switch (_currentSort) {
      case LibrarySort.recent:
        return l10n.recentlyAddedSort;
      case LibrarySort.title:
        return l10n.bookTitleSort;
      case LibrarySort.author:
        return l10n.authorNameSort;
    }
  }

  void _navigateToAddBook() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddBookOptionsScreen()),
    );
  }

  void _navigateToBookDetail(int bookId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => BookDetailScreenNew(bookId: bookId)),
    );
  }

  void _toggleFavorite(int bookId) {
    HapticFeedback.lightImpact();
    ref.read(bookActionsProvider).toggleFavorite(bookId);
  }
}

class _ViewToggleButton extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDark;

  const _ViewToggleButton({
    required this.icon,
    required this.isSelected,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space10),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).colorScheme.primary.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        ),
        child: Icon(
          icon,
          size: 20,
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : (isDark ? AppTheme.warmGray500 : AppTheme.warmGray400),
        ),
      ),
    );
  }
}

class _SortOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDark;

  const _SortOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.space16,
          vertical: AppTheme.space14,
        ),
        margin: const EdgeInsets.only(bottom: AppTheme.space8),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
              : (isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray50),
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          border: isSelected
              ? Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.3))
              : null,
        ),
        child: Row(
          children: [
            Text(
              label,
              style: AppTheme.bodyMedium.copyWith(
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : (isDark ? AppTheme.warmGray300 : AppTheme.warmGray700),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
            const Spacer(),
            if (isSelected)
              Icon(
                Icons.check_rounded,
                size: 20,
                color: Theme.of(context).colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}
