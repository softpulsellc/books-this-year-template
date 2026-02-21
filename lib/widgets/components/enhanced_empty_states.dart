import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../design_system/app_theme.dart';
import '../illustrations/illustrations.dart';

// ═══════════════════════════════════════════════════════════════════════════
// ENHANCED EMPTY STATES
// ═══════════════════════════════════════════════════════════════════════════
// UX: Empty states should guide users, not just inform them.
// Each empty state has: illustration, clear message, single clear action.

/// Empty library state - no books added yet
class EmptyLibraryState extends StatelessWidget {
  final VoidCallback onAddBook;
  final bool isDark;

  const EmptyLibraryState({
    super.key,
    required this.onAddBook,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.space32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedEmptyBooksIllustration(
              size: 180,
              isDark: isDark,
            ),
            const SizedBox(height: AppTheme.space32),
            Text(
              'Kütüphanen boş',
              style: AppTheme.headlineSmall.copyWith(
                color: isDark ? AppTheme.white : AppTheme.warmGray900,
              ),
            ),
            const SizedBox(height: AppTheme.space12),
            Text(
              'İlk kitabını ekleyerek\nokuma yolculuğuna başla',
              style: AppTheme.bodyMedium.copyWith(
                color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.space32),
            _PrimaryActionButton(
              label: 'İlk Kitabını Ekle',
              icon: Icons.add_rounded,
              onTap: onAddBook,
            ),
            const SizedBox(height: AppTheme.space16),
            // Secondary hint
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.space16,
                vertical: AppTheme.space12,
              ),
              decoration: BoxDecoration(
                color: isDark 
                    ? AppTheme.darkSurfaceElevated 
                    : AppTheme.warmGray100,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    color: AppTheme.amber500,
                    size: 18,
                  ),
                  const SizedBox(width: AppTheme.space10),
                  Text(
                    'ISBN ile hızlıca ekleyebilirsin',
                    style: AppTheme.bodySmall.copyWith(
                      color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms);
  }
}


/// Empty favorites state
class EmptyFavoritesState extends StatelessWidget {
  final VoidCallback onBrowseLibrary;
  final bool isDark;

  const EmptyFavoritesState({
    super.key,
    required this.onBrowseLibrary,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.space32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Heart icon with books
            Container(
              padding: const EdgeInsets.all(AppTheme.space24),
              decoration: BoxDecoration(
                color: AppTheme.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.favorite_border_rounded,
                size: 56,
                color: AppTheme.error.withValues(alpha: 0.5),
              ),
            ).animate(onPlay: (c) => c.repeat(reverse: true))
              .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 1500.ms),
            const SizedBox(height: AppTheme.space32),
            Text(
              'Henüz favori yok',
              style: AppTheme.headlineSmall.copyWith(
                color: isDark ? AppTheme.white : AppTheme.warmGray900,
              ),
            ),
            const SizedBox(height: AppTheme.space12),
            Text(
              'Sevdiğin kitapları favorilere ekle\nve kolayca ulaş',
              style: AppTheme.bodyMedium.copyWith(
                color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.space32),
            _SecondaryActionButton(
              label: 'Kütüphaneye Git',
              icon: Icons.library_books_rounded,
              onTap: onBrowseLibrary,
              isDark: isDark,
            ),
            const SizedBox(height: AppTheme.space20),
            // Tip
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.touch_app_rounded,
                  color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
                  size: 16,
                ),
                const SizedBox(width: AppTheme.space8),
                Text(
                  'Kitap kartında kalp ikonuna dokun',
                  style: AppTheme.bodySmall.copyWith(
                    color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms);
  }
}


/// Empty notes state for a book
class EmptyNotesState extends StatelessWidget {
  final VoidCallback onAddNote;
  final bool isDark;

  const EmptyNotesState({
    super.key,
    required this.onAddNote,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          NotesIllustration(
            size: 120,
            isDark: isDark,
          ),
          const SizedBox(height: AppTheme.space20),
          Text(
            'Henüz not yok',
            style: AppTheme.titleMedium.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
          ),
          const SizedBox(height: AppTheme.space8),
          Text(
            'Düşüncelerini ve alıntıları kaydet',
            style: AppTheme.bodySmall.copyWith(
              color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppTheme.space20),
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              onAddNote();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.space20,
                vertical: AppTheme.space12,
              ),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                border: Border.all(
                  color: AppTheme.primary.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.edit_rounded,
                    color: AppTheme.primary,
                    size: 18,
                  ),
                  const SizedBox(width: AppTheme.space8),
                  Text(
                    'Not Ekle',
                    style: AppTheme.labelMedium.copyWith(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }
}


/// Empty currently reading state
class EmptyCurrentlyReadingState extends StatelessWidget {
  final VoidCallback onStartReading;
  final bool isDark;

  const EmptyCurrentlyReadingState({
    super.key,
    required this.onStartReading,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.space20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [AppTheme.darkSurfaceElevated, AppTheme.darkSurface]
              : [AppTheme.white, AppTheme.warmGray50],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
        boxShadow: isDark ? null : AppTheme.shadowSm,
      ),
      child: Row(
        children: [
          ReadingProgressIllustration(
            size: 80,
            isDark: isDark,
          ),
          const SizedBox(width: AppTheme.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Şu an okuduğun kitap yok',
                  style: AppTheme.titleSmall.copyWith(
                    color: isDark ? AppTheme.white : AppTheme.warmGray900,
                  ),
                ),
                const SizedBox(height: AppTheme.space4),
                Text(
                  'Bir kitap seç ve okumaya başla',
                  style: AppTheme.bodySmall.copyWith(
                    color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                  ),
                ),
                const SizedBox(height: AppTheme.space12),
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    onStartReading();
                  },
                  child: Text(
                    'Kitap Seç →',
                    style: AppTheme.labelMedium.copyWith(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0);
  }
}


/// Empty search results
class EmptySearchState extends StatelessWidget {
  final String query;
  final VoidCallback onClearSearch;
  final bool isDark;

  const EmptySearchState({
    super.key,
    required this.query,
    required this.onClearSearch,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 64,
              color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
            ),
            const SizedBox(height: AppTheme.space20),
            Text(
              '"$query" bulunamadı',
              style: AppTheme.titleMedium.copyWith(
                color: isDark ? AppTheme.white : AppTheme.warmGray900,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.space8),
            Text(
              'Farklı anahtar kelimeler dene\nveya yeni kitap ekle',
              style: AppTheme.bodySmall.copyWith(
                color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.space24),
            GestureDetector(
              onTap: onClearSearch,
              child: Text(
                'Aramayı Temizle',
                style: AppTheme.labelMedium.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 300.ms);
  }
}


// ═══════════════════════════════════════════════════════════════════════════
// HELPER WIDGETS
// ═══════════════════════════════════════════════════════════════════════════

class _PrimaryActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _PrimaryActionButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.space24,
          vertical: AppTheme.space16,
        ),
        decoration: BoxDecoration(
          gradient: AppTheme.primaryGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primary.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppTheme.white, size: 20),
            const SizedBox(width: AppTheme.space10),
            Text(
              label,
              style: AppTheme.labelLarge.copyWith(
                color: AppTheme.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    ).animate()
      .fadeIn(delay: 200.ms)
      .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1));
  }
}

class _SecondaryActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool isDark;

  const _SecondaryActionButton({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.space20,
          vertical: AppTheme.space14,
        ),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurfaceElevated : AppTheme.white,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          border: Border.all(
            color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray300,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isDark ? AppTheme.warmGray300 : AppTheme.warmGray700,
              size: 20,
            ),
            const SizedBox(width: AppTheme.space10),
            Text(
              label,
              style: AppTheme.labelMedium.copyWith(
                color: isDark ? AppTheme.warmGray300 : AppTheme.warmGray700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
