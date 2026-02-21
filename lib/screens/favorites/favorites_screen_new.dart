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
import '../book_detail/book_detail_screen_new.dart';

class FavoritesScreenNew extends ConsumerWidget {
  const FavoritesScreenNew({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final favoritesAsync = ref.watch(favoriteBooksProvider);

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 80,
            floating: true,
            pinned: false,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.favorite_rounded,
                        color: AppTheme.error,
                        size: 28,
                      ),
                      const SizedBox(width: AppTheme.space12),
                      Text(
                        l10n.favorites,
                        style: AppTheme.headlineMedium.copyWith(
                          color: isDark ? AppTheme.white : AppTheme.warmGray900,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Content
          favoritesAsync.when(
            data: (books) {
              if (books.isEmpty) {
                return SliverFillRemaining(
                  child: _buildEmptyState(context, l10n, isDark),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppTheme.space16),
                          child: _buildHeader(context, books.length, l10n, isDark),
                        );
                      }

                      final bookIndex = index - 1;
                      if (bookIndex >= books.length) return null;

                      final book = books[bookIndex];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppTheme.space12),
                        child: _FavoriteBookCard(
                          book: book,
                          onTap: () => _navigateToBookDetail(context, book.id!),
                          onRemove: () => _removeFavorite(ref, book.id!),
                        ),
                      );
                    },
                    childCount: books.length + 1,
                  ),
                ),
              );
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
    );
  }

  Widget _buildHeader(BuildContext context, int count, AppLocalizations l10n, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.error.withOpacity(0.1),
            Theme.of(context).colorScheme.primary.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        border: Border.all(
          color: AppTheme.error.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.space12),
            decoration: BoxDecoration(
              color: AppTheme.error.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: Icon(
              Icons.favorite_rounded,
              color: AppTheme.error,
              size: 24,
            ),
          ),
          const SizedBox(width: AppTheme.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count ${l10n.books}',
                  style: AppTheme.titleLarge.copyWith(
                    color: isDark ? AppTheme.white : AppTheme.warmGray900,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.inYourFavorites,
                  style: AppTheme.bodySmall.copyWith(
                    color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n, bool isDark) {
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
                Icons.favorite_border_rounded,
                size: 56,
                color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
              ),
            ),
            const SizedBox(height: AppTheme.space24),
            Text(
              l10n.noFavorites,
              style: AppTheme.titleLarge.copyWith(
                color: isDark ? AppTheme.white : AppTheme.warmGray900,
              ),
            ),
            const SizedBox(height: AppTheme.space8),
            Text(
              l10n.tapHeartToAddFavorites,
              style: AppTheme.bodyMedium.copyWith(
                color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToBookDetail(BuildContext context, int bookId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => BookDetailScreenNew(bookId: bookId)),
    );
  }

  void _removeFavorite(WidgetRef ref, int bookId) {
    HapticFeedback.mediumImpact();
    ref.read(bookActionsProvider).toggleFavorite(bookId);
  }
}

class _FavoriteBookCard extends StatelessWidget {
  final BookModel book;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;

  const _FavoriteBookCard({
    required this.book,
    this.onTap,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Dismissible(
      key: Key('favorite_${book.id}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onRemove?.call(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppTheme.space24),
        decoration: BoxDecoration(
          color: AppTheme.error,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        ),
        child: const Icon(
          Icons.favorite_border_rounded,
          color: Colors.white,
          size: 28,
        ),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppTheme.space16),
          decoration: BoxDecoration(
            color: isDark ? AppTheme.darkSurface : AppTheme.white,
            borderRadius: BorderRadius.circular(AppTheme.radiusCard),
            boxShadow: isDark ? null : AppTheme.shadowMd,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BookCover(
                imagePath: book.imagePath,
                title: book.title,
                size: BookCoverSize.medium,
                heroTag: 'favorite_cover_${book.id}',
              ),
              const SizedBox(width: AppTheme.space16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: AppTheme.titleMedium.copyWith(
                        color: isDark ? AppTheme.white : AppTheme.warmGray900,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppTheme.space4),
                    Text(
                      book.author,
                      style: AppTheme.bodySmall.copyWith(
                        color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppTheme.space12),
                    Row(
                      children: [
                        _StatusBadge(status: book.status, l10n: l10n),
                        const Spacer(),
                        GestureDetector(
                          onTap: onRemove,
                          child: Container(
                            padding: const EdgeInsets.all(AppTheme.space8),
                            decoration: BoxDecoration(
                              color: AppTheme.error.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                            ),
                            child: Icon(
                              Icons.favorite_rounded,
                              size: 20,
                              color: AppTheme.error,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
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
        horizontal: AppTheme.space10,
        vertical: AppTheme.space6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppTheme.radiusChip),
      ),
      child: Text(
        text,
        style: AppTheme.labelSmall.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
