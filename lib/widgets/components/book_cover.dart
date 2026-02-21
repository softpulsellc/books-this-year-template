import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../design_system/app_theme.dart';

enum BookCoverSize { tiny, small, medium, large, xLarge }

class BookCover extends StatelessWidget {
  final String? imagePath;
  final String? title;
  final BookCoverSize size;
  final bool showShadow;
  final VoidCallback? onTap;
  final String? heroTag;

  const BookCover({
    super.key,
    this.imagePath,
    this.title,
    this.size = BookCoverSize.medium,
    this.showShadow = true,
    this.onTap,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final dimensions = _getDimensions();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Widget cover = Container(
      width: dimensions.width,
      height: dimensions.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_getBorderRadius()),
        boxShadow: showShadow ? AppTheme.shadowBook : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_getBorderRadius()),
        child: _buildCoverContent(context, dimensions, isDark),
      ),
    );

    if (heroTag != null) {
      cover = Hero(tag: heroTag!, child: cover);
    }

    if (onTap != null) {
      cover = GestureDetector(
        onTap: onTap,
        child: cover,
      );
    }

    return cover;
  }

  bool _isNetworkUrl(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  Widget _buildCoverContent(BuildContext context, Size dimensions, bool isDark) {
    if (imagePath != null && imagePath!.isNotEmpty) {
      // Check if it's a network URL
      if (_isNetworkUrl(imagePath!)) {
        return CachedNetworkImage(
          imageUrl: imagePath!,
          width: dimensions.width,
          height: dimensions.height,
          fit: BoxFit.cover,
          placeholder: (context, url) => _buildLoadingPlaceholder(context, dimensions, isDark),
          errorWidget: (context, url, error) => _buildPlaceholder(context, dimensions, isDark),
        );
      }
      
      // Local file
      final file = File(imagePath!);
      if (file.existsSync()) {
        return Image.file(
          file,
          width: dimensions.width,
          height: dimensions.height,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _buildPlaceholder(context, dimensions, isDark),
        );
      }
    }
    return _buildPlaceholder(context, dimensions, isDark);
  }

  Widget _buildLoadingPlaceholder(BuildContext context, Size dimensions, bool isDark) {
    return Container(
      width: dimensions.width,
      height: dimensions.height,
      decoration: BoxDecoration(
        gradient: isDark ? AppTheme.darkCardGradient : AppTheme.heroGradient,
      ),
      child: Center(
        child: SizedBox(
          width: _getIconSize() * 0.6,
          height: _getIconSize() * 0.6,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context, Size dimensions, bool isDark) {
    return Container(
      width: dimensions.width,
      height: dimensions.height,
      decoration: BoxDecoration(
        gradient: isDark ? AppTheme.darkCardGradient : AppTheme.heroGradient,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.auto_stories_rounded,
            size: _getIconSize(),
            color: Colors.white.withOpacity(0.9),
          ),
          if (title != null && size != BookCoverSize.tiny && size != BookCoverSize.small) ...[
            const SizedBox(height: AppTheme.space8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppTheme.space8),
              child: Text(
                title!,
                style: AppTheme.labelSmall.copyWith(
                  color: Colors.white.withOpacity(0.9),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Size _getDimensions() {
    switch (size) {
      case BookCoverSize.tiny:
        return const Size(AppTheme.bookCoverTinyW, AppTheme.bookCoverTinyH);
      case BookCoverSize.small:
        return const Size(AppTheme.bookCoverSmallW, AppTheme.bookCoverSmallH);
      case BookCoverSize.medium:
        return const Size(AppTheme.bookCoverMediumW, AppTheme.bookCoverMediumH);
      case BookCoverSize.large:
        return const Size(AppTheme.bookCoverLargeW, AppTheme.bookCoverLargeH);
      case BookCoverSize.xLarge:
        return const Size(AppTheme.bookCoverXLargeW, AppTheme.bookCoverXLargeH);
    }
  }

  double _getBorderRadius() {
    switch (size) {
      case BookCoverSize.tiny:
        return AppTheme.radiusXs;
      case BookCoverSize.small:
        return AppTheme.radiusSm;
      case BookCoverSize.medium:
        return AppTheme.radiusMd;
      case BookCoverSize.large:
      case BookCoverSize.xLarge:
        return AppTheme.radiusLg;
    }
  }

  double _getIconSize() {
    switch (size) {
      case BookCoverSize.tiny:
        return 16;
      case BookCoverSize.small:
        return 24;
      case BookCoverSize.medium:
        return 32;
      case BookCoverSize.large:
        return 40;
      case BookCoverSize.xLarge:
        return 56;
    }
  }
}
