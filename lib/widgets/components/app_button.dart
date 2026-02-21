import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../design_system/app_theme.dart';

enum AppButtonSize { small, medium, large }
enum AppButtonVariant { filled, outlined, ghost, gradient }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final AppButtonSize size;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool isFullWidth;
  final Color? color;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.trailingIcon,
    this.size = AppButtonSize.medium,
    this.variant = AppButtonVariant.filled,
    this.isLoading = false,
    this.isFullWidth = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveColor = color ?? AppTheme.primary;
    
    final height = switch (size) {
      AppButtonSize.small => AppTheme.buttonHeightSm,
      AppButtonSize.medium => AppTheme.buttonHeightMd,
      AppButtonSize.large => AppTheme.buttonHeightLg,
    };

    final textStyle = switch (size) {
      AppButtonSize.small => AppTheme.labelSmall,
      AppButtonSize.medium => AppTheme.labelMedium,
      AppButtonSize.large => AppTheme.labelLarge,
    };

    final iconSize = switch (size) {
      AppButtonSize.small => 16.0,
      AppButtonSize.medium => 20.0,
      AppButtonSize.large => 24.0,
    };

    final horizontalPadding = switch (size) {
      AppButtonSize.small => AppTheme.space12,
      AppButtonSize.medium => AppTheme.space20,
      AppButtonSize.large => AppTheme.space24,
    };

    Widget content = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading)
          SizedBox(
            width: iconSize,
            height: iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: _getContentColor(isDark, effectiveColor),
            ),
          )
        else if (icon != null)
          Icon(icon, size: iconSize),
        if ((icon != null || isLoading) && label.isNotEmpty)
          SizedBox(width: AppTheme.space8),
        if (label.isNotEmpty)
          Text(
            label,
            style: textStyle.copyWith(fontWeight: FontWeight.w600),
          ),
        if (trailingIcon != null) ...[
          SizedBox(width: AppTheme.space8),
          Icon(trailingIcon, size: iconSize),
        ],
      ],
    );

    switch (variant) {
      case AppButtonVariant.filled:
        return SizedBox(
          width: isFullWidth ? double.infinity : null,
          height: height,
          child: FilledButton(
            onPressed: isLoading ? null : () {
              HapticFeedback.lightImpact();
              onPressed?.call();
            },
            style: FilledButton.styleFrom(
              backgroundColor: effectiveColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusButton),
              ),
            ),
            child: content,
          ),
        );

      case AppButtonVariant.outlined:
        return SizedBox(
          width: isFullWidth ? double.infinity : null,
          height: height,
          child: OutlinedButton(
            onPressed: isLoading ? null : () {
              HapticFeedback.lightImpact();
              onPressed?.call();
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: effectiveColor,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              side: BorderSide(color: effectiveColor, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusButton),
              ),
            ),
            child: content,
          ),
        );

      case AppButtonVariant.ghost:
        return SizedBox(
          width: isFullWidth ? double.infinity : null,
          height: height,
          child: TextButton(
            onPressed: isLoading ? null : () {
              HapticFeedback.lightImpact();
              onPressed?.call();
            },
            style: TextButton.styleFrom(
              foregroundColor: effectiveColor,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusButton),
              ),
            ),
            child: content,
          ),
        );

      case AppButtonVariant.gradient:
        return SizedBox(
          width: isFullWidth ? double.infinity : null,
          height: height,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppTheme.heroGradient,
              borderRadius: BorderRadius.circular(AppTheme.radiusButton),
              boxShadow: AppTheme.shadowPrimary,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: isLoading ? null : () {
                  HapticFeedback.lightImpact();
                  onPressed?.call();
                },
                borderRadius: BorderRadius.circular(AppTheme.radiusButton),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: DefaultTextStyle(
                    style: textStyle.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                    child: IconTheme(
                      data: IconThemeData(color: Colors.white, size: iconSize),
                      child: content,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
    }
  }

  Color _getContentColor(bool isDark, Color effectiveColor) {
    switch (variant) {
      case AppButtonVariant.filled:
      case AppButtonVariant.gradient:
        return Colors.white;
      case AppButtonVariant.outlined:
      case AppButtonVariant.ghost:
        return effectiveColor;
    }
  }
}

class IconActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? backgroundColor;
  final double size;
  final String? tooltip;

  const IconActionButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.color,
    this.backgroundColor,
    this.size = 44,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveColor = color ?? (isDark ? AppTheme.white : AppTheme.warmGray900);
    final effectiveBgColor = backgroundColor ?? 
        (isDark ? AppTheme.darkSurfaceElevated : AppTheme.warmGray100);

    Widget button = GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onPressed?.call();
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: effectiveBgColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        ),
        child: Icon(
          icon,
          size: size * 0.5,
          color: effectiveColor,
        ),
      ),
    );

    if (tooltip != null) {
      button = Tooltip(message: tooltip!, child: button);
    }

    return button;
  }
}

class FloatingAddButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? label;

  const FloatingAddButton({
    super.key,
    this.onPressed,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        onPressed?.call();
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: label != null ? AppTheme.space20 : AppTheme.space16,
          vertical: AppTheme.space16,
        ),
        decoration: BoxDecoration(
          gradient: AppTheme.heroGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          boxShadow: AppTheme.shadowPrimary,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.add_rounded,
              color: Colors.white,
              size: 24,
            ),
            if (label != null) ...[
              const SizedBox(width: AppTheme.space8),
              Text(
                label!,
                style: AppTheme.labelLarge.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
