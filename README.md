# Books This Year

A minimal, offline-first reading tracker app built with Flutter for iOS and Android. Track your yearly reading goal, manage your book library, and view detailed statistics.

## Features

### Free Features
- ✅ Add, edit, and delete books
- ✅ Track reading status (To Read, Reading, Finished)
- ✅ Set yearly reading goals
- ✅ View progress towards your goal
- ✅ Add start/finish dates and tags
- ✅ Add notes to books
- ✅ Search and filter books
- ✅ Basic statistics (total finished, monthly count, top author)
- ✅ Multi-language support (Turkish, English, Spanish, French, Russian, Chinese)
- ✅ Light/Dark theme

### Premium Features (Yearly Subscription or Lifetime Purchase)
- ⭐ Advanced statistics with charts
- ⭐ Monthly breakdown visualization
- ⭐ Tag distribution analysis
- ⭐ Last 30 days trend
- ⭐ Export to CSV
- ⭐ Export year summary to PDF
- ⭐ Backup/Restore (JSON format)
- ⭐ Home screen widgets (coming soon)
- ⭐ Custom themes and app icons (coming soon)

## Tech Stack

- **Framework**: Flutter 3.0+
- **State Management**: Riverpod
- **Database**: Drift (SQLite)
- **Payments**: RevenueCat
- **Charts**: fl_chart
- **Localization**: flutter_localizations + intl
- **Export**: csv, pdf, share_plus

## Project Structure

```
lib/
├── data/
│   ├── database/
│   │   └── database.dart          # Drift database schema
│   ├── models/
│   │   ├── book_model.dart        # Book data model
│   │   ├── note_model.dart        # Note data model
│   │   └── settings_model.dart    # Settings data model
│   └── repositories/
│       ├── book_repository.dart   # Book data operations
│       ├── settings_repository.dart
│       └── entitlement_repository.dart  # RevenueCat integration
├── providers/
│   ├── database_provider.dart     # Database & repository providers
│   ├── books_provider.dart        # Book state management
│   ├── settings_provider.dart     # Settings state management
│   ├── premium_provider.dart      # Premium status management
│   └── stats_provider.dart        # Statistics calculations
├── screens/
│   ├── main_screen.dart           # Bottom navigation
│   ├── home_screen.dart           # Dashboard with progress
│   ├── library_screen.dart        # Book list with search/filter
│   ├── stats_screen.dart          # Statistics (free + premium)
│   ├── settings_screen.dart       # App settings
│   ├── add_book_screen.dart       # Add new book
│   ├── book_detail_screen.dart    # View/edit book details
│   └── paywall_screen.dart        # Premium purchase screen
├── services/
│   ├── export_service.dart        # CSV export & backup
│   └── pdf_export_service.dart    # PDF export
├── l10n/
│   ├── app_en.arb                 # English translations
│   ├── app_tr.arb                 # Turkish translations
│   ├── app_es.arb                 # Spanish translations
│   ├── app_fr.arb                 # French translations
│   ├── app_ru.arb                 # Russian translations
│   └── app_zh.arb                 # Chinese translations
└── main.dart                      # App entry point
```

## Setup Instructions

### Prerequisites

1. **Flutter SDK**: Install Flutter 3.0 or higher
   ```bash
   flutter --version
   ```

2. **IDE**: VS Code or Android Studio with Flutter plugins

3. **Platform SDKs**:
   - For iOS: Xcode 14+ (macOS only)
   - For Android: Android Studio with SDK 21+

### Installation Steps

1. **Clone or create the project**:
   ```bash
   flutter create books_this_year
   cd books_this_year
   ```

2. **Copy all project files** to the project directory

3. **Install dependencies**:
   ```bash
   flutter pub get
   ```

4. **Generate Drift database code**:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

5. **Generate localization files**:
   ```bash
   flutter gen-l10n
   ```

### RevenueCat Configuration

1. **Create a RevenueCat account**: https://www.revenuecat.com/

2. **Create a new app** in RevenueCat dashboard

3. **Configure products**:
   - Create entitlement: `premium`
   - Create products:
     - `premium_yearly` (subscription, annual)
     - `premium_lifetime` (non-consumable)

4. **Get API keys**:
   - iOS: Get the iOS API key
   - Android: Get the Android API key

5. **Update [`main.dart`](lib/main.dart:13)**:
   ```dart
   await entitlementRepo.initialize('YOUR_REVENUECAT_API_KEY');
   ```
   Replace `YOUR_REVENUECAT_API_KEY` with your actual key.

6. **Configure App Store Connect / Google Play Console**:
   - Create the same product IDs in your store
   - Link products in RevenueCat dashboard

### iOS Setup

1. **Update [`ios/Runner/Info.plist`](ios/Runner/Info.plist)**:
   ```xml
   <key>CFBundleLocalizations</key>
   <array>
       <string>en</string>
       <string>tr</string>
       <string>es</string>
       <string>fr</string>
       <string>ru</string>
       <string>zh</string>
   </array>
   ```

2. **Configure signing** in Xcode:
   - Open `ios/Runner.xcworkspace`
   - Select Runner target
   - Set your Team and Bundle Identifier

3. **Enable In-App Purchases** capability in Xcode

### Android Setup

1. **Update [`android/app/build.gradle`](android/app/build.gradle)**:
   ```gradle
   android {
       defaultConfig {
           minSdkVersion 21
           targetSdkVersion 33
       }
   }
   ```

2. **Configure signing** for release builds

3. **Add billing permission** in [`android/app/src/main/AndroidManifest.xml`](android/app/src/main/AndroidManifest.xml):
   ```xml
   <uses-permission android:name="com.android.vending.BILLING" />
   ```

## Running the App

### Development

```bash
# Run on connected device/emulator
flutter run

# Run with specific device
flutter devices
flutter run -d <device-id>

# Run in release mode
flutter run --release
```

### Building

**iOS**:
```bash
flutter build ios --release
# Then open Xcode to archive and upload
```

**Android**:
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

## Database Schema

The app uses Drift (SQLite) with the following tables:

### Books Table
- `id`: Primary key
- `title`: Book title (required)
- `author`: Author name (required)
- `status`: to_read | reading | finished
- `startDate`: When started reading (optional)
- `finishDate`: When finished reading (optional)
- `tags`: JSON array of tags
- `createdAt`: Creation timestamp
- `updatedAt`: Last update timestamp

### Notes Table
- `id`: Primary key
- `bookId`: Foreign key to Books
- `text`: Note content
- `createdAt`: Creation timestamp

### Settings Table
- `id`: Primary key
- `yearlyGoal`: Target books per year (default: 24)
- `currentYear`: Current year
- `locale`: Language code (tr, en, es, fr, ru, zh)
- `theme`: light | dark

## Localization

The app supports 6 languages with full translations:
- 🇹🇷 Turkish (default)
- 🇬🇧 English
- 🇪🇸 Spanish
- 🇫🇷 French
- 🇷🇺 Russian
- 🇨🇳 Chinese

Language is auto-detected from device settings and can be changed in Settings.

## Premium Features Implementation

### Export CSV
Uses [`export_service.dart`](lib/services/export_service.dart) to generate CSV files with all book data. Files are saved to app documents directory and can be shared via system share sheet.

### Export PDF
Uses [`pdf_export_service.dart`](lib/services/pdf_export_service.dart) to generate year summary PDFs with statistics and book lists.

### Backup/Restore
Creates JSON backup files containing all books and metadata. Users can share backups to cloud storage (iCloud/Google Drive) manually.

### Advanced Stats
Premium users see:
- Monthly breakdown bar chart
- Tag distribution
- Last 30 days trend
- Average reading time

## State Management

The app uses Riverpod for state management:

- **Providers**: Defined in [`lib/providers/`](lib/providers/)
- **Repository Pattern**: Data access through repositories
- **Reactive UI**: Screens watch providers and rebuild on changes
- **Actions**: Mutations through action providers that invalidate relevant state

## Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/book_repository_test.dart
```

## Privacy & Data

- **No user accounts**: All data stored locally on device
- **No analytics**: No tracking or data collection
- **RevenueCat only**: Only external service for payment processing
- **GDPR compliant**: Users control all their data
- **Export/Backup**: Users can export all data anytime

## Troubleshooting

### Build Runner Issues
```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### Localization Not Working
```bash
flutter clean
flutter pub get
flutter gen-l10n
```

### RevenueCat Errors
- Verify API key is correct
- Check product IDs match exactly
- Ensure products are approved in store
- Test with sandbox accounts

### Database Errors
- Delete app and reinstall
- Check Drift generated files exist
- Verify schema version matches

## Contributing

This is a minimal MVP. Future enhancements:
- Cloud sync with user accounts
- Social features (share reading lists)
- Book cover images
- Reading challenges
- Goodreads integration
- Home screen widgets
- Custom themes

## License

MIT License - feel free to use and modify for your projects.

## Support

For issues or questions:
1. Check this README
2. Review code comments
3. Check RevenueCat documentation
4. Review Flutter/Drift documentation

## Version History

- **1.0.0** (2024): Initial release
  - Core reading tracker
  - Premium features
  - 6 language support
  - iOS + Android

---

Built with ❤️ using Flutter
