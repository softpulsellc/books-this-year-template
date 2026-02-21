import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/book_model.dart';
import '../../design_system/app_theme.dart';
import '../../generated/l10n/app_localizations.dart';
import '../../providers/theme_provider.dart';
import 'book_cover.dart';
import 'progress_ring.dart';

class BookCard extends StatelessWidget {
  final BookModel book;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;
  final bool showProgress;
  final bool compact;

  const BookCard({
    super.key,
    required this.book,
    this.onTap,
    this.onFavoriteToggle,
    this.showProgress = true,
    this.compact = false,
  });

  double get progress {
    if (book.pageCount == null || book.pageCount == 0) return 0;
    return ((book.currentPage ?? 0) / book.pageCount!).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(compact ? AppTheme.space12 : AppTheme.space16),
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
              size: compact ? BookCoverSize.small : BookCoverSize.medium,
              heroTag: 'book_cover_${book.id}',
            ),
            SizedBox(width: compact ? AppTheme.space12 : AppTheme.space16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              style: compact 
                                  ? AppTheme.titleSmall 
                                  : AppTheme.titleMedium,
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
                          ],
                        ),
                      ),
                      if (onFavoriteToggle != null)
                        GestureDetector(
                          onTap: onFavoriteToggle,
                          child: Icon(
                            book.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                            size: 22,
                            color: book.isFavorite ? AppTheme.error : AppTheme.warmGray400,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.space12),
                  Row(
                    children: [
                      _StatusBadge(status: book.status, l10n: l10n),
                      const Spacer(),
                      if (showProgress && book.status == BookStatus.reading && book.pageCount != null)
                        _ProgressIndicator(progress: progress, book: book, l10n: l10n),
                    ],
                  ),
                ],
              ),
            ),
          ],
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

class _ProgressIndicator extends StatelessWidget {
  final double progress;
  final BookModel book;
  final AppLocalizations l10n;

  const _ProgressIndicator({
    required this.progress,
    required this.book,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '${(progress * 100).round()}%',
          style: AppTheme.labelMedium.copyWith(
            color: AppTheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: AppTheme.space8),
        SizedBox(
          width: 60,
          child: LinearProgressBar(
            progress: progress,
            height: 6,
            animate: false,
          ),
        ),
      ],
    );
  }
}

class CurrentlyReadingCard extends ConsumerWidget {
  final BookModel book;
  final VoidCallback? onTap;
  final Function(int)? onPageUpdate;
  final VoidCallback? onSetPage;

  const CurrentlyReadingCard({
    super.key,
    required this.book,
    this.onTap,
    this.onPageUpdate,
    this.onSetPage,
  });

  double get progress {
    if (book.pageCount == null || book.pageCount == 0) return 0;
    return ((book.currentPage ?? 0) / book.pageCount!).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final themePreset = ref.watch(themePresetProvider);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppTheme.space20),
        decoration: BoxDecoration(
          gradient: themePreset.heroGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          boxShadow: AppTheme.shadowLg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.auto_stories_rounded,
                  color: Colors.white.withValues(alpha: 0.9),
                  size: 20,
                ),
                const SizedBox(width: AppTheme.space8),
                Text(
                  l10n.currentlyReading,
                  style: AppTheme.labelMedium.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                // Percentage badge
                if (book.pageCount != null && book.pageCount! > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.space10,
                      vertical: AppTheme.space4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                    ),
                    child: Text(
                      '${(progress * 100).round()}%',
                      style: AppTheme.labelSmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppTheme.space16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BookCover(
                  imagePath: book.imagePath,
                  title: book.title,
                  size: BookCoverSize.medium,
                  heroTag: 'reading_${book.id}',
                ),
                const SizedBox(width: AppTheme.space16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        style: AppTheme.titleMedium.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppTheme.space4),
                      Text(
                        book.author,
                        style: AppTheme.bodySmall.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (book.pageCount != null) ...[
                        const SizedBox(height: AppTheme.space12),
                        // Progress bar
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 8,
                            backgroundColor: Colors.white.withValues(alpha: 0.2),
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        ),
                        const SizedBox(height: AppTheme.space8),
                        // Page count with tap to edit
                        GestureDetector(
                          onTap: onSetPage,
                          child: Row(
                            children: [
                              Icon(
                                Icons.menu_book_rounded,
                                size: 14,
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                              const SizedBox(width: AppTheme.space6),
                              Text(
                                '${book.currentPage ?? 0} / ${book.pageCount} ${l10n.pages}',
                                style: AppTheme.labelSmall.copyWith(
                                  color: Colors.white.withValues(alpha: 0.9),
                                ),
                              ),
                              const SizedBox(width: AppTheme.space6),
                              Icon(
                                Icons.edit_rounded,
                                size: 12,
                                color: Colors.white.withValues(alpha: 0.6),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            if (book.pageCount != null && onPageUpdate != null) ...[
              const SizedBox(height: AppTheme.space16),
              Row(
                children: [
                  _QuickPageButton(
                    label: '-10',
                    onTap: () => onPageUpdate?.call(-10),
                  ),
                  const SizedBox(width: AppTheme.space6),
                  _QuickPageButton(
                    label: '-1',
                    onTap: () => onPageUpdate?.call(-1),
                  ),
                  const SizedBox(width: AppTheme.space6),
                  _QuickPageButton(
                    label: '+1',
                    onTap: () => onPageUpdate?.call(1),
                    isPrimary: true,
                  ),
                  const SizedBox(width: AppTheme.space6),
                  _QuickPageButton(
                    label: '+10',
                    onTap: () => onPageUpdate?.call(10),
                    isPrimary: true,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0);
  }
}

class _QuickPageButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  const _QuickPageButton({
    required this.label,
    required this.onTap,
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
              ? Colors.white 
              : Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        ),
        child: Text(
          label,
          style: AppTheme.labelMedium.copyWith(
            color: isPrimary ? AppTheme.secondary : Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class HorizontalBookCard extends StatelessWidget {
  final BookModel book;
  final VoidCallback? onTap;

  const HorizontalBookCard({
    super.key,
    required this.book,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BookCover(
              imagePath: book.imagePath,
              title: book.title,
              size: BookCoverSize.large,
              heroTag: 'horizontal_${book.id}',
            ),
            const SizedBox(height: AppTheme.space12),
            Text(
              book.title,
              style: AppTheme.titleSmall,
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
          ],
        ),
      ),
    );
  }
}
