# Project OG - Flutter Firebase Architecture Guide

## Table of Contents

1. [Project Structure](#project-structure)
2. [Setup Instructions](#setup-instructions)
3. [Architecture Overview](#architecture-overview)
4. [State Management](#state-management)
5. [Best Practices](#best-practices)
6. [Performance Tips](#performance-tips)
7. [Deployment](#deployment)

---

## Project Structure

```
lib/
├── core/                          # Core functionality
│   ├── constants/
│   │   └── app_constants.dart    # Colors, strings, enums
│   ├── theme/
│   │   └── app_theme.dart        # Theme configuration
│   └── utils/
│       ├── validators.dart       # Input validators
│       ├── formatters.dart       # Data formatters
│       └── helpers.dart          # Helper functions
│
├── data/                          # Data layer (Repository pattern)
│   ├── models/
│   │   └── models.dart           # Data models
│   ├── services/
│   │   └── firebase_service.dart # Firebase integration
│   └── repositories/
│       └── repositories.dart     # Repository implementations
│
├── domain/                        # Business logic layer (Optional)
│   ├── entities/
│   │   └── entities.dart        # Domain entities
│   └── usecases/
│       └── usecases.dart        # Use cases
│
├── presentation/                  # UI layer
│   ├── providers/
│   │   └── app_providers.dart   # Riverpod providers
│   ├── screens/
│   │   ├── dashboard/
│   │   │   └── dashboard_screen.dart
│   │   ├── public_panel/
│   │   ├── admin_panel/
│   │   ├── chat/
│   │   ├── issues/
│   │   └── notifications/
│   └── widgets/
│       └── custom_widgets.dart  # Reusable widgets
│
├── main.dart                      # App entry point
└── config.dart                    # App configuration

assets/
├── images/                        # Image assets
├── icons/                         # Icon assets
└── fonts/                         # Custom fonts

firebase/
├── firestore.rules               # Firestore security rules
├── storage.rules                 # Storage security rules
└── functions/                    # Cloud functions (if needed)
```

---

## Setup Instructions

### 1. Flutter Project Setup

```bash
# Create new Flutter project
flutter create project_og

# Add Flutter dependencies
flutter pub add flutter_riverpod firebase_core firebase_auth cloud_firestore \
  firebase_messaging firebase_storage provider intl cached_network_image \
  dio connectivity_plus shared_preferences hive logger

# Get dependencies
flutter pub get
```

### 2. Firebase Configuration

#### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Add project"
3. Enter "project-og"
4. Enable Google Analytics

#### Step 2: Add Android App

1. Register Android app: `com.example.project_og`
2. Download `google-services.json`
3. Place in `android/app/`
4. Update `android/build.gradle`:

```gradle
buildscript {
  dependencies {
    classpath 'com.google.gms:google-services:4.3.15'
  }
}
```

5. Update `android/app/build.gradle`:

```gradle
apply plugin: 'com.android.application'
apply plugin: 'com.google.gms.google-services'
```

#### Step 3: Add iOS App

1. Register iOS app: `com.example.projectOg`
2. Download `GoogleService-Info.plist`
3. Add to Xcode project:
   - Select project → Targets → Build Phases
   - Add to Copy Bundle Resources

#### Step 4: Initialize Firebase in main.dart

```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
```

### 3. Firebase Services Configuration

#### Enable Firebase Features:

1. **Authentication:**
   - Go to Authentication → Sign-in method
   - Enable Email/Password

2. **Firestore Database:**
   - Create database in production mode
   - Copy security rules from `firebase/firestore.rules`

3. **Firebase Storage:**
   - Create storage bucket
   - Copy security rules from `firebase/storage.rules`

4. **Cloud Messaging:**
   - Enable FCM in project settings
   - Download service account key

---

## Architecture Overview

### Clean Architecture Layers

#### 1. Presentation Layer

- **Screens:** Full page views (Dashboard, Chat, etc.)
- **Widgets:** Reusable UI components
- **Providers:** State management with Riverpod

```dart
// Example: Dashboard Provider
final dashboardProvider = FutureProvider((ref) async {
  final issueRepo = ref.watch(issueRepositoryProvider);
  final issues = await issueRepo.getRecentIssues();
  return issues;
});
```

#### 2. Data Layer

- **Services:** Firebase operations
- **Repositories:** Abstracts service layer
- **Models:** Data structures with serialization

```dart
// Service Layer
class FirebaseService {
  Future<IssueModel?> getIssue(String id) async {
    final doc = await _firestore.collection('issues').doc(id).get();
    return IssueModel.fromFirestore(doc);
  }
}

// Repository Layer
class IssueRepository {
  final FirebaseService _service;

  Future<IssueModel?> getIssue(String id) => _service.getIssue(id);
}
```

#### 3. Domain Layer (Optional)

- **Entities:** Pure business objects
- **Use Cases:** Business logic

---

## State Management

### Using Riverpod

#### Basic Patterns

```dart
// Simple Future Provider
final userProvider = FutureProvider<UserModel?>((ref) async {
  final repo = ref.watch(userRepositoryProvider);
  return repo.getUser(userId);
});

// Stream Provider (Real-time updates)
final messagesProvider = StreamProvider<List<MessageModel>>((ref) {
  final chatId = 'chat_123';
  return ref.watch(chatRepositoryProvider).getMessagesStream(chatId);
});

// State Notifier Provider (Mutable state)
final searchProvider = StateNotifierProvider<SearchNotifier, AsyncValue>((ref) {
  return SearchNotifier(ref.watch(issueRepositoryProvider));
});

// Family Provider (with parameters)
final issueProvider = FutureProvider.family<IssueModel?, String>((ref, issueId) async {
  return ref.watch(issueRepositoryProvider).getIssue(issueId);
});
```

#### Watching Providers in Widgets

```dart
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Read current value
    final data = ref.watch(userProvider);

    // Listen for changes
    ref.listen(notificationProvider, (previous, next) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(next.message))
      );
    });

    // Handle AsyncValue (loading, error, data)
    return data.when(
      loading: () => const CircularProgressIndicator(),
      error: (error, stack) => Text('Error: $error'),
      data: (user) => Text('Hello ${user.name}'),
    );
  }
}
```

---

## Best Practices

### 1. Error Handling

```dart
// Repository Pattern Error Handling
try {
  final issue = await _firebaseService.getIssue(issueId);
  return issue;
} catch (e) {
  print('Error fetching issue: $e');
  rethrow; // or return null/default
}
```

### 2. Real-time Updates

```dart
// Use StreamProviders for real-time data
final chatMessagesProvider = StreamProvider.family<List<MessageModel>, String>((ref, chatId) {
  return ref.watch(chatRepositoryProvider).getMessagesStream(chatId);
});

// In widget
final messages = ref.watch(chatMessagesProvider(chatId));
```

### 3. Pagination

```dart
class PaginationNotifier extends StateNotifier<List<IssueModel>> {
  final IssueRepository _repo;
  int _page = 0;

  Future<void> loadMore() async {
    final newIssues = await _repo.getIssuesPaginated(_page);
    state = [...state, ...newIssues];
    _page++;
  }
}
```

### 4. Input Validation

```dart
class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email required';
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'Enter valid email';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password required';
    if (value.length < 6) return 'Min 6 characters';
    return null;
  }
}
```

### 5. Caching Strategy

```dart
final userCacheProvider = StateProvider<Map<String, UserModel>>((ref) {
  return {};
});

// In repository
Future<UserModel?> getUser(String id) async {
  final cache = ref.watch(userCacheProvider);
  if (cache.containsKey(id)) {
    return cache[id];
  }

  final user = await _firebaseService.getUser(id);
  ref.read(userCacheProvider.notifier).state[id] = user!;
  return user;
}
```

---

## Performance Tips

### 1. Query Optimization

```dart
// ✅ Good: Filter early, limit results
final issues = _firestore
    .collection('issues')
    .where('district', isEqualTo: district)
    .where('status', isEqualTo: 'open')
    .limit(20)
    .snapshots();

// ❌ Bad: Retrieve all and filter in app
final issues = _firestore
    .collection('issues')
    .snapshots()
    .map((snap) => snap.docs
        .where((doc) => doc['district'] == district)
        .toList());
```

### 2. Efficient Image Loading

```dart
import 'package:cached_network_image/cached_network_image.dart';

CachedNetworkImage(
  imageUrl: 'https://...',
  placeholder: (context, url) => const ShimmerLoading(),
  errorWidget: (context, url, error) => const Icon(Icons.error),
  cacheManager: CacheManager.instance,
)
```

### 3. Lazy Loading Lists

```dart
ListView.builder(
  itemCount: issues.length,
  itemBuilder: (context, index) {
    if (index == issues.length - 1) {
      // Load next page
      ref.read(paginationProvider).loadMore();
    }
    return IssueCard(issue: issues[index]);
  },
)
```

### 4. Debounce Search

```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  return TextField(
    onChanged: (query) {
      // Debounce using Future.delayed
      Future.delayed(Duration(milliseconds: 500), () {
        ref.read(searchProvider.notifier).search(query);
      });
    },
  );
}
```

---

## Deployment

### Android Release Build

```bash
# Generate release APK
flutter build apk --release

# Upload to Play Store
cd android
fastlane supply --aab build/app/outputs/bundle/release/app-release.aab
```

### iOS Release Build

```bash
# Generate release IPA
flutter build ios --release

# Archive and upload
cd ios
xcodebuild -workspace Runner.xcworkspace -scheme Runner -configuration Release -archivePath build/Runner.xcarchive archive
xcodebuild -exportArchive -archivePath build/Runner.xcarchive -exportOptionsPlist options.plist -exportPath build/ipa
```

### Firebase Deployment Checklist

- [ ] Update `google-services.json` for production
- [ ] Set Firestore security rules
- [ ] Configure Firebase Storage rules
- [ ] Enable required Firebase services
- [ ] Set up Cloud Messaging keys
- [ ] Test authentication flow
- [ ] Verify all APIs are accessible
- [ ] Load test database
- [ ] Monitor Firebase console

---

## Testing

### Unit Tests

```dart
test('Issue validation', () {
  expect(
    Validators.validateIssueTitle(''),
    'Title required',
  );
});
```

### Widget Tests

```dart
testWidgets('Dashboard loads', (WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());
  expect(find.text('Dashboard'), findsOneWidget);
});
```

### Integration Tests

```dart
testWidgets('Submit issue flow', (WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());

  // Tap report issue
  await tester.tap(find.byIcon(Icons.add_circle));
  await tester.pumpAndSettle();

  // Fill form
  await tester.enterText(find.byType(TextField).first, 'Test Issue');
  await tester.tap(find.text('Submit'));
  await tester.pumpAndSettle();

  expect(find.text('Success'), findsOneWidget);
});
```

---

## Firebase Monitoring

### Set Up Crashlytics

```dart
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
  runApp(const MyApp());
}
```

### Enable Analytics

```dart
import 'package:firebase_analytics/firebase_analytics.dart';

final analytics = FirebaseAnalytics.instance;

// Log event
analytics.logEvent(
  name: 'issue_reported',
  parameters: {
    'category': 'Infrastructure',
    'priority': 'high',
  },
);
```

---

## References

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Flutter Setup](https://firebase.flutter.dev)
- [Riverpod Documentation](https://riverpod.dev)
- [Clean Architecture in Flutter](https://resocoder.com/flutter-clean-architecture)
