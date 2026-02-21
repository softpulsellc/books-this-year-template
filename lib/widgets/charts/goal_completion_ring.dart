import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../design_system/app_theme.dart';
import '../../generated/l10n/app_localizations.dart';

// ═══════════════════════════════════════════════════════════════════════════
// GOAL COMPLETION RING - Animated Achievement Display
// ═══════════════════════════════════════════════════════════════════════════
// UX: Large centered ring with celebration animations creates focal point
// for achievement. Pulsing effect on completion provides dopamine-triggering
// feedback that encourages continued reading.

class GoalCompletionRing extends StatefulWidget {
  final int completed;
  final int goal;
  final String label;
  final bool showCelebration;
  final bool isDark;

  const GoalCompletionRing({
    super.key,
    required this.completed,
    required this.goal,
    required this.label,
    this.showCelebration = true,
    required this.isDark,
  });

  @override
  State<GoalCompletionRing> createState() => _GoalCompletionRingState();
}

class _GoalCompletionRingState extends State<GoalCompletionRing>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _pulseController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _progressAnimation = CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeOutCubic,
    );
    
    _progressController.forward();
    
    if (widget.completed >= widget.goal && widget.showCelebration) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.goal > 0 
        ? (widget.completed / widget.goal).clamp(0.0, 1.0) 
        : 0.0;
    final isComplete = widget.completed >= widget.goal;

    return Container(
      padding: const EdgeInsets.all(AppTheme.space24),
      decoration: BoxDecoration(
        gradient: isComplete
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primary.withValues(alpha: 0.1),
                  AppTheme.amber500.withValues(alpha: 0.05),
                ],
              )
            : null,
        color: isComplete ? null : (widget.isDark ? AppTheme.darkSurfaceElevated : AppTheme.white),
        borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
        boxShadow: widget.isDark ? null : AppTheme.shadowMd,
      ),
      child: Column(
        children: [
          Text(
            widget.label,
            style: AppTheme.labelMedium.copyWith(
              color: widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: AppTheme.space20),
          _buildMainRing(progress, isComplete),
          const SizedBox(height: AppTheme.space20),
          _buildStatusMessage(isComplete),
        ],
      ),
    );
  }

  Widget _buildMainRing(double progress, bool isComplete) {
    return SizedBox(
      width: 180,
      height: 180,
      child: AnimatedBuilder(
        animation: Listenable.merge([_progressAnimation, _pulseController]),
        builder: (context, child) {
          final pulseScale = isComplete ? 1.0 + (_pulseController.value * 0.03) : 1.0;
          
          return Transform.scale(
            scale: pulseScale,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (isComplete)
                  Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primary.withValues(alpha: 0.3),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                  ),
                SizedBox(
                  width: 160,
                  height: 160,
                  child: CircularProgressIndicator(
                    value: 1,
                    strokeWidth: 14,
                    backgroundColor: widget.isDark
                        ? AppTheme.warmGray700.withValues(alpha: 0.3)
                        : AppTheme.warmGray200,
                    color: Colors.transparent,
                  ),
                ),
                SizedBox(
                  width: 160,
                  height: 160,
                  child: CircularProgressIndicator(
                    value: progress * _progressAnimation.value,
                    strokeWidth: 14,
                    strokeCap: StrokeCap.round,
                    backgroundColor: Colors.transparent,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isComplete ? AppTheme.success : AppTheme.primary,
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isComplete)
                      Icon(Icons.emoji_events_rounded, color: AppTheme.amber500, size: 32)
                          .animate(onPlay: (c) => c.repeat())
                          .shimmer(duration: 2000.ms),
                    Text(
                      '${(widget.completed * _progressAnimation.value).round()}',
                      style: AppTheme.displayLarge.copyWith(
                        color: widget.isDark ? AppTheme.white : AppTheme.warmGray900,
                        fontWeight: FontWeight.w700,
                        fontSize: 48,
                      ),
                    ),
                    Text(
                      '/ ${widget.goal}',
                      style: AppTheme.titleMedium.copyWith(
                        color: widget.isDark ? AppTheme.warmGray400 : AppTheme.warmGray500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusMessage(bool isComplete) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.space16, vertical: AppTheme.space10),
      decoration: BoxDecoration(
        color: isComplete
            ? AppTheme.success.withValues(alpha: 0.1)
            : (widget.isDark ? AppTheme.warmGray700.withValues(alpha: 0.5) : AppTheme.warmGray100),
        borderRadius: BorderRadius.circular(AppTheme.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isComplete ? Icons.celebration_rounded : Icons.trending_up_rounded,
            color: isComplete ? AppTheme.success : AppTheme.primary,
            size: 18,
          ),
          const SizedBox(width: AppTheme.space8),
          Text(
            isComplete
                ? AppLocalizations.of(context)!.congratsGoalReached
                : AppLocalizations.of(context)!.booksRemaining(widget.goal - widget.completed),
            style: AppTheme.labelMedium.copyWith(
              color: isComplete
                  ? AppTheme.success
                  : (widget.isDark ? AppTheme.warmGray300 : AppTheme.warmGray600),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
