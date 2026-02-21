class SettingsModel {
  final int? id;
  final int yearlyGoal;
  final int currentYear;
  final String locale;
  final String theme;
  final String termsOfServiceUrl;
  final String privacyPolicyUrl;

  SettingsModel({
    this.id,
    required this.yearlyGoal,
    required this.currentYear,
    required this.locale,
    required this.theme,
    this.termsOfServiceUrl = 'https://booksthisyear.com/terms',
    this.privacyPolicyUrl = 'https://booksthisyear.com/privacy',
  });

  SettingsModel copyWith({
    int? id,
    int? yearlyGoal,
    int? currentYear,
    String? locale,
    String? theme,
    String? termsOfServiceUrl,
    String? privacyPolicyUrl,
  }) {
    return SettingsModel(
      id: id ?? this.id,
      yearlyGoal: yearlyGoal ?? this.yearlyGoal,
      currentYear: currentYear ?? this.currentYear,
      locale: locale ?? this.locale,
      theme: theme ?? this.theme,
      termsOfServiceUrl: termsOfServiceUrl ?? this.termsOfServiceUrl,
      privacyPolicyUrl: privacyPolicyUrl ?? this.privacyPolicyUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'yearlyGoal': yearlyGoal,
      'currentYear': currentYear,
      'locale': locale,
      'theme': theme,
      'termsOfServiceUrl': termsOfServiceUrl,
      'privacyPolicyUrl': privacyPolicyUrl,
    };
  }

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      id: json['id'] as int?,
      yearlyGoal: json['yearlyGoal'] as int,
      currentYear: json['currentYear'] as int,
      locale: json['locale'] as String,
      theme: json['theme'] as String,
      termsOfServiceUrl: (json['termsOfServiceUrl'] as String?) ?? 'https://booksthisyear.com/terms',
      privacyPolicyUrl: (json['privacyPolicyUrl'] as String?) ?? 'https://booksthisyear.com/privacy',
    );
  }
}
