import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../generated/l10n/app_localizations.dart';
import '../../design_system/app_theme.dart';
import '../../providers/books_provider.dart';
import '../../data/models/book_model.dart';
import '../book_detail/book_detail_screen_new.dart';

// Notification model
class AppNotification {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime createdAt;
  final bool isRead;
  final int? bookId;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.createdAt,
    this.isRead = false,
    this.bookId,
  });
}

enum NotificationType {
  readingReminder,
  goalProgress,
  streak,
  newBook,
  tip,
}

// Localized notification data class
class LocalizedNotification {
  final String id;
  final String Function(AppLocalizations l10n) getTitle;
  final String Function(AppLocalizations l10n) getMessage;
  final NotificationType type;
  final DateTime createdAt;
  final bool isRead;
  final int? bookId;

  LocalizedNotification({
    required this.id,
    required this.getTitle,
    required this.getMessage,
    required this.type,
    required this.createdAt,
    this.isRead = false,
    this.bookId,
  });
}

// Provider for notifications
final notificationsDataProvider = FutureProvider<List<LocalizedNotification>>((ref) async {
  final books = await ref.watch(booksProvider.future);
  final toReadBooks = books.where((b) => b.status == BookStatus.toRead).toList();
  final readingBooks = books.where((b) => b.status == BookStatus.reading).toList();
  final finishedBooks = books.where((b) => b.status == BookStatus.finished).toList();
  
  final notifications = <LocalizedNotification>[];
  final now = DateTime.now();
  
  // Reading reminder for books in progress
  for (final book in readingBooks) {
    if (book.updatedAt.difference(now).inDays.abs() > 3) {
      notifications.add(LocalizedNotification(
        id: 'reading_${book.id}',
        getTitle: (l10n) => l10n.continueReading,
        getMessage: (l10n) => l10n.continueReadingMessage(book.title),
        type: NotificationType.readingReminder,
        createdAt: now,
        bookId: book.id,
      ));
    }
  }
  
  // Goal progress notification
  final thisYear = now.year;
  final finishedThisYear = finishedBooks.where((b) => 
    b.finishDate?.year == thisYear
  ).length;
  
  if (finishedThisYear > 0 && finishedThisYear % 5 == 0) {
    notifications.add(LocalizedNotification(
      id: 'goal_$finishedThisYear',
      getTitle: (l10n) => l10n.congratulations,
      getMessage: (l10n) => l10n.booksFinishedThisYear(finishedThisYear),
      type: NotificationType.goalProgress,
      createdAt: now,
    ));
  }
  
  // Tip notification
  if (toReadBooks.isNotEmpty) {
    final count = toReadBooks.length;
    notifications.add(LocalizedNotification(
      id: 'tip_toread',
      getTitle: (l10n) => l10n.readingSuggestion,
      getMessage: (l10n) => l10n.booksWaitingInList(count),
      type: NotificationType.tip,
      createdAt: now,
    ));
  }
  
  // Sort by date
  notifications.sort((a, b) => b.createdAt.compareTo(a.createdAt));
  
  return notifications;
});

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final notificationsAsync = ref.watch(notificationsDataProvider);

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // App Bar
          SliverAppBar(
            backgroundColor: isDark ? AppTheme.darkBg : AppTheme.cream,
            surfaceTintColor: Colors.transparent,
            pinned: true,
            expandedHeight: 120,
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
            flexibleSpace: FlexibleSpaceBar(
              background: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 60, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.notifications,
                        style: AppTheme.headlineMedium.copyWith(
                          color: isDark ? AppTheme.white : AppTheme.warmGray900,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // Content
          SliverPadding(
            padding: const EdgeInsets.all(AppTheme.space20),
            sliver: notificationsAsync.when(
              data: (notifications) {
                if (notifications.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: _buildEmptyState(context, l10n, isDark),
                  );
                }
                
                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final notification = notifications[index];
                      return _NotificationCard(
                        notification: notification,
                        isDark: isDark,
                        onTap: () => _handleNotificationTap(context, notification),
                      ).animate(delay: (index * 80).ms)
                        .fadeIn(duration: 300.ms)
                        .slideX(begin: 0.1, end: 0);
                    },
                    childCount: notifications.length,
                  ),
                );
              },
              loading: () => const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (_, __) => SliverFillRemaining(
                child: _buildEmptyState(context, l10n, isDark),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n, bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.space24),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkSurface : AppTheme.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              boxShadow: isDark ? null : AppTheme.shadowSm,
            ),
            child: Icon(
              Icons.notifications_off_outlined,
              size: 64,
              color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray400,
            ),
          ),
          const SizedBox(height: AppTheme.space24),
          Text(
            l10n.noNotifications,
            style: AppTheme.titleMedium.copyWith(
              color: isDark ? AppTheme.white : AppTheme.warmGray900,
            ),
          ),
          const SizedBox(height: AppTheme.space8),
          Text(
            l10n.noNotificationsDescription,
            style: AppTheme.bodyMedium.copyWith(
              color: isDark ? AppTheme.warmGray500 : AppTheme.warmGray600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _handleNotificationTap(BuildContext context, LocalizedNotification notification) {
    HapticFeedback.lightImpact();
    
    if (notification.bookId != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => BookDetailScreenNew(bookId: notification.bookId!),
        ),
      );
    }
  }
}

class _NotificationCard extends StatelessWidget {
  final LocalizedNotification notification;
  final bool isDark;
  final VoidCallback onTap;

  const _NotificationCard({
    required this.notification,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppTheme.space12),
        padding: const EdgeInsets.all(AppTheme.space16),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurface : AppTheme.white,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          border: Border.all(
            color: _getTypeColor().withOpacity(0.3),
            width: 1,
          ),
          boxShadow: isDark ? null : AppTheme.shadowSm,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(AppTheme.space12),
              decoration: BoxDecoration(
                color: _getTypeColor().withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Icon(
                _getTypeIcon(),
                color: _getTypeColor(),
                size: 24,
              ),
            ),
            const SizedBox(width: AppTheme.space12),
            
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Builder(
                    builder: (context) {
                      final l10n = AppLocalizations.of(context)!;
                      return Text(
                        notification.getTitle(l10n),
                        style: AppTheme.titleSmall.copyWith(
                          color: isDark ? AppTheme.white : AppTheme.warmGray900,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: AppTheme.space4),
                  Builder(
                    builder: (context) {
                      final l10n = AppLocalizations.of(context)!;
                      return Text(
                        notification.getMessage(l10n),
                    style: AppTheme.bodySmall.copyWith(
                      color: isDark ? AppTheme.warmGray400 : AppTheme.warmGray600,
                    ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      );
                    },
                  ),
                  const SizedBox(height: AppTheme.space8),
                  Text(
                    _formatTime(notification.createdAt, context),
                    style: AppTheme.labelSmall.copyWith(
                      color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray500,
                    ),
                  ),
                ],
              ),
            ),
            
            // Arrow
            if (notification.bookId != null)
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: isDark ? AppTheme.warmGray600 : AppTheme.warmGray400,
              ),
          ],
        ),
      ),
    );
  }

  IconData _getTypeIcon() {
    switch (notification.type) {
      case NotificationType.readingReminder:
        return Icons.menu_book_rounded;
      case NotificationType.goalProgress:
        return Icons.emoji_events_rounded;
      case NotificationType.streak:
        return Icons.local_fire_department_rounded;
      case NotificationType.newBook:
        return Icons.auto_stories_rounded;
      case NotificationType.tip:
        return Icons.lightbulb_outline_rounded;
    }
  }

  Color _getTypeColor() {
    switch (notification.type) {
      case NotificationType.readingReminder:
        return AppTheme.primary;
      case NotificationType.goalProgress:
        return AppTheme.success;
      case NotificationType.streak:
        return AppTheme.accent;
      case NotificationType.newBook:
        return AppTheme.secondary;
      case NotificationType.tip:
        return AppTheme.warning;
    }
  }

  String _formatTime(DateTime dateTime, BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final diff = now.difference(dateTime);
    
    if (diff.inMinutes < 60) {
      return l10n.minutesAgo(diff.inMinutes);
    } else if (diff.inHours < 24) {
      return l10n.hoursAgo(diff.inHours);
    } else {
      return l10n.daysAgo(diff.inDays);
    }
  }
}
