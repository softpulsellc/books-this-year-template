class ReadingStreakModel {
  final Map<int, bool> weeklyActivity; // 0=Monday, 6=Sunday
  final int currentStreak;
  final DateTime? lastReadDate;

  ReadingStreakModel({
    required this.weeklyActivity,
    required this.currentStreak,
    this.lastReadDate,
  });

  factory ReadingStreakModel.empty() {
    return ReadingStreakModel(
      weeklyActivity: {
        0: false, // Monday
        1: false, // Tuesday
        2: false, // Wednesday
        3: false, // Thursday
        4: false, // Friday
        5: false, // Saturday
        6: false, // Sunday
      },
      currentStreak: 0,
    );
  }

  ReadingStreakModel copyWith({
    Map<int, bool>? weeklyActivity,
    int? currentStreak,
    DateTime? lastReadDate,
  }) {
    return ReadingStreakModel(
      weeklyActivity: weeklyActivity ?? this.weeklyActivity,
      currentStreak: currentStreak ?? this.currentStreak,
      lastReadDate: lastReadDate ?? this.lastReadDate,
    );
  }
}
