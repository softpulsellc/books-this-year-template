import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../generated/l10n/app_localizations.dart';
import '../../providers/books_provider.dart';
import '../../providers/settings_provider.dart';
import '../../data/models/book_model.dart';
import '../../design_system/app_theme.dart';
import '../../widgets/components/book_card.dart';
import '../../widgets/components/section_header.dart';
import '../../widgets/components/daily_streak_card.dart';
import '../../widgets/charts/reading_chart.dart';
import '../add_book_options_screen.dart';
import '../add_book_screen.dart';
import '../book_detail/book_detail_screen_new.dart';
import '../notifications/notifications_screen.dart';

class HomeScreenNew extends ConsumerStatefulWidget {
  const HomeScreenNew({super.key});

  @override
  ConsumerState<HomeScreenNew> createState() => _HomeScreenNewState();
}

class _HomeScreenNewState extends ConsumerState<HomeScreenNew> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final finishedBooksAsync = ref.watch(finishedBooksThisYearProvider);
    final allBooksAsync = ref.watch(searchBooksProvider(''));
    final toReadBooksAsync = ref.watch(toReadBooksProvider);
    final settingsAsync = ref.watch(settingsProvider);
    final streakAsync = ref.watch(readingStreakProvider);

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
      body: RefreshIndicator(
        onRefresh: () async {
          HapticFeedback.mediumImpact();
          ref.invalidate(finishedBooksThisYearProvider);
          ref.invalidate(searchBooksProvider(''));
          ref.invalidate(toReadBooksProvider);
          ref.invalidate(readingStreakProvider);
          ref.invalidate(favoriteBooksProvider);
        },
        color: Theme.of(context).colorScheme.primary,
        child: CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            // Custom App Bar
            _buildAppBar(context, l10n, isDark),

            // Content
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const SizedBox(height: AppTheme.space16),

                  // Goal Progress Card
                  settingsAsync.when(
                    data: (settings) => finishedBooksAsync.when(
                      data: (books) => GoalProgressChart(
                        current: books.length,
                        goal: settings?.yearlyGoal ?? 24,
                        label: l10n.yearlyGoal,
                      ),
                      loading: () => _buildLoadingCard(context),
                      error: (_, __) => const SizedBox.shrink(),
                    ),
                    loading: () => _buildLoadingCard(context),
                    error: (_, __) => const SizedBox.shrink(),
                  ),

                  const SizedBox(height: AppTheme.space24),

                  // Daily Streak Card
                  streakAsync.when(
                    data: (streakData) {
                      final weeklyActivity = streakData['weeklyActivity'] as Map<int, bool>;
                      final currentStreak = streakData['currentStreak'] as int;
                      return DailyStreakCard(
                        weeklyActivity: weeklyActivity,
                        currentStreak: currentStreak,
                      );
                    },
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),

                  const SizedBox(height: AppTheme.space24),

                  // Currently Reading Section
                  allBooksAsync.when(
                    data: (books) {
                      final readingBooks = books.where((b) => b.status == BookStatus.reading).toList();
                      if (readingBooks.isEmpty) return const SizedBox.shrink();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionHeader(
                            title: l10n.currentlyReading,
                            actionText: readingBooks.length > 1 ? '${readingBooks.length} ${l10n.books}' : null,
                          ),
                          const SizedBox(height: AppTheme.space16),
                          ...readingBooks.take(2).map((book) => Padding(
                            padding: const EdgeInsets.only(bottom: AppTheme.space12),
                            child: CurrentlyReadingCard(
                              book: book,
                              onTap: () => _navigateToBookDetail(book.id!),
                              onPageUpdate: (delta) => _updatePage(book, delta),
                              onSetPage: () => _showPageInputDialog(book),
                            ),
                          )),
                          const SizedBox(height: AppTheme.space8),
                        ],
                      );
                    },
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),

                  // Quick Stats Row
                  finishedBooksAsync.when(
                    data: (books) => _buildQuickStats(context, books, l10n, isDark),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),

                  const SizedBox(height: AppTheme.space24),

                  // To Read List
                  toReadBooksAsync.when(
                    data: (books) {
                      if (books.isEmpty) return const SizedBox.shrink();
                      
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionHeader(
                            title: l10n.toReadList,
                            actionText: books.length > 3 ? l10n.seeAll : null,
                            actionIcon: books.length > 3 ? Icons.arrow_forward_ios_rounded : null,
                            onActionTap: () {
                              // Navigate to library with filter
                            },
                          ),
                          const SizedBox(height: AppTheme.space16),
                          SizedBox(
                            height: 260,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              itemCount: books.take(5).length,
                              separatorBuilder: (_, __) => const SizedBox(width: AppTheme.space16),
                              itemBuilder: (context, index) {
                                final book = books[index];
                                return HorizontalBookCard(
                                  book: book,
                                  onTap: () => _navigateToBookDetail(book.id!),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: AppTheme.space16),
                        ],
                      );
                    },
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),

                  // Recently Added
                  allBooksAsync.when(
                    data: (books) {
                      if (books.isEmpty) {
                        return _buildEmptyState(context, l10n, isDark);
                      }
                      
                      final recentBooks = books.take(5).toList();
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionHeader(
                            title: l10n.recentlyAdded,
                          ),
                          const SizedBox(height: AppTheme.space16),
                          ...recentBooks.asMap().entries.map((entry) {
                            final index = entry.key;
                            final book = entry.value;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: AppTheme.space12),
                              child: BookCard(
                                book: book,
                                onTap: () => _navigateToBookDetail(book.id!),
                                onFavoriteToggle: () => _toggleFavorite(book.id!),
                                compact: true,
                              ),
                            );
                          }),
                        ],
                      );
                    },
                    loading: () => _buildLoadingCard(context),
                    error: (_, __) => const SizedBox.shrink(),
                  ),

                  // Bottom padding for FAB
                  const SizedBox(height: 100),
                ]),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(context, l10n),
    );
  }

  Widget _buildAppBar(BuildContext context, AppLocalizations l10n, bool isDark) {
    return SliverAppBar(
      expandedHeight: 100,
      floating: true,
      pinned: false,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        background: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getGreeting(l10n),
                      style: AppTheme.bodyMedium.copyWith(
                        color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                      ),
                    ),
                    const SizedBox(height: AppTheme.space4),
                    Text(
                      l10n.booksThisYear,
                      style: AppTheme.headlineMedium.copyWith(
                        color: isDark ? AppTheme.white : AppTheme.warmGray900,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    // Search Button
                    GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AddBookScreen(initialMode: AddBookMode.online),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(AppTheme.space8),
                        decoration: BoxDecoration(
                          color: isDark ? AppTheme.darkSurface : AppTheme.white,
                          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                          boxShadow: isDark ? null : AppTheme.shadowSm,
                        ),
                        child: Icon(
                          Icons.search_rounded,
                          size: 20,
                          color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray700,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppTheme.space8),
                    // Notifications Button
                    GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NotificationsScreen(),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(AppTheme.space8),
                        decoration: BoxDecoration(
                          color: isDark ? AppTheme.darkSurface : AppTheme.white,
                          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                          boxShadow: isDark ? null : AppTheme.shadowSm,
                        ),
                        child: Icon(
                          Icons.notifications_none_rounded,
                          size: 20,
                          color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context, List<BookModel> finishedBooks, AppLocalizations l10n, bool isDark) {
    final thisMonth = finishedBooks.where((b) {
      final now = DateTime.now();
      return b.finishDate?.month == now.month && b.finishDate?.year == now.year;
    }).length;

    final totalPages = finishedBooks.fold<int>(0, (sum, book) => sum + (book.pageCount ?? 0));

    return Row(
      children: [
        Expanded(
          child: _QuickStatItem(
            value: '${finishedBooks.length}',
            label: l10n.totalFinished,
            icon: Icons.check_circle_outline_rounded,
            color: AppTheme.success,
            isDark: isDark,
          ),
        ),
        const SizedBox(width: AppTheme.space12),
        Expanded(
          child: _QuickStatItem(
            value: '$thisMonth',
            label: l10n.finishedThisMonth,
            icon: Icons.calendar_today_rounded,
            color: Theme.of(context).colorScheme.primary,
            isDark: isDark,
          ),
        ),
        const SizedBox(width: AppTheme.space12),
        Expanded(
          child: _QuickStatItem(
            value: _formatNumber(totalPages),
            label: l10n.pages,
            icon: Icons.menu_book_rounded,
            color: AppTheme.accent,
            isDark: isDark,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space32),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        boxShadow: isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.space20),
            decoration: BoxDecoration(
              color: AppTheme.primarySurface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.auto_stories_rounded,
              size: 48,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppTheme.space20),
          Text(
            l10n.noBooks,
            style: AppTheme.titleLarge.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
          ),
          const SizedBox(height: AppTheme.space8),
          Text(
            l10n.noBooksDescription,
            style: AppTheme.bodyMedium.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppTheme.space24),
          FilledButton.icon(
            onPressed: () => _navigateToAddBook(),
            icon: const Icon(Icons.add_rounded),
            label: Text(l10n.addBook),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingCard(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: AppTheme.warmGray100,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
      ),
      child: Center(
        child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary),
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
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.space20,
              vertical: AppTheme.space16,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.add_rounded, color: Colors.white),
                const SizedBox(width: AppTheme.space8),
                Text(
                  l10n.addBook,
                  style: AppTheme.labelLarge.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getGreeting(AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    if (hour < 12) return '${l10n.goodMorning} 👋';
    if (hour < 18) return '${l10n.goodAfternoon} 👋';
    return '${l10n.goodEvening} 👋';
  }

  String _formatNumber(int number) {
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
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

  Future<void> _updatePage(BookModel book, int delta) async {
    HapticFeedback.lightImpact();
    final newPage = ((book.currentPage ?? 0) + delta).clamp(0, book.pageCount ?? 0);
    final updatedBook = book.copyWith(
      currentPage: newPage,
      updatedAt: DateTime.now(),
    );
    await ref.read(bookActionsProvider).updateBook(updatedBook);
    // Invalidate providers to refresh UI immediately
    ref.invalidate(searchBooksProvider(''));
  }

  void _toggleFavorite(int bookId) {
    HapticFeedback.lightImpact();
    ref.read(bookActionsProvider).toggleFavorite(bookId);
  }

  void _showPageInputDialog(BookModel book) {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: (book.currentPage ?? 0).toString());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurface : AppTheme.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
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
              const SizedBox(height: 20),
              Text(
                l10n.updatePageTitle,
                style: AppTheme.titleLarge.copyWith(
                  color: isDark ? AppTheme.white : AppTheme.warmGray900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                book.title,
                style: AppTheme.bodyMedium.copyWith(
                  color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 24),
              // Progress slider
              if (book.pageCount != null && book.pageCount! > 0) ...[
                SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: Theme.of(context).colorScheme.primary,
                    inactiveTrackColor: isDark ? AppTheme.warmGray700 : AppTheme.warmGray200,
                    thumbColor: Theme.of(context).colorScheme.primary,
                    overlayColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                    trackHeight: 8,
                  ),
                  child: StatefulBuilder(
                    builder: (context, setSliderState) {
                      double currentValue = double.tryParse(controller.text) ?? 0;
                      return Column(
                        children: [
                          Slider(
                            value: currentValue.clamp(0, book.pageCount!.toDouble()),
                            min: 0,
                            max: book.pageCount!.toDouble(),
                            divisions: book.pageCount,
                            onChanged: (value) {
                              setSliderState(() {
                                controller.text = value.round().toString();
                              });
                            },
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '0',
                                style: AppTheme.labelSmall.copyWith(
                                  color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
                                ),
                              ),
                              Text(
                                '${book.pageCount}',
                                style: AppTheme.labelSmall.copyWith(
                                  color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
              ],
              // Manual input
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: AppTheme.headlineSmall.copyWith(
                        color: isDark ? AppTheme.white : AppTheme.warmGray900,
                      ),
                      decoration: InputDecoration(
                        hintText: '0',
                        suffixText: '/ ${book.pageCount ?? "?"}',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(l10n.cancel),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: () async {
                        final newPage = int.tryParse(controller.text) ?? 0;
                        final clampedPage = newPage.clamp(0, book.pageCount ?? newPage);
                        final updatedBook = book.copyWith(
                          currentPage: clampedPage,
                          updatedAt: DateTime.now(),
                        );
                        await ref.read(bookActionsProvider).updateBook(updatedBook);
                        ref.invalidate(searchBooksProvider(''));
                        Navigator.pop(context);
                        HapticFeedback.mediumImpact();
                      },
                      child: Text(l10n.save),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickStatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;
  final bool isDark;

  const _QuickStatItem({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: isDark ? null : AppTheme.shadowSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.space8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(height: AppTheme.space12),
          Text(
            value,
            style: AppTheme.headlineSmall.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppTheme.space2),
          Text(
            label,
            style: AppTheme.labelSmall.copyWith(
              color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
