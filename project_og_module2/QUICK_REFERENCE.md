# Project OG - Quick Start Reference

## 🎯 5-Minute Quick Start

### 1. Initial Setup

```bash
# Navigate to project
cd project_og_module2

# Get dependencies
flutter pub get

# Run app
flutter run
```

### 2. Firebase Setup

1. Go to https://console.firebase.google.com
2. Create project "project-og"
3. Add iOS app
4. Add Android app
5. Download configuration files
6. Place in android/app/ and ios/Runner/

### 3. Update Credentials

Edit `lib/firebase_options.dart`:

- Replace API keys with your Firebase credentials
- Or run: `flutterfire configure --project=project-og`

### 4. Deploy Security Rules

1. Go to Firebase Console → Firestore
2. Copy content from `firebase/firestore.rules`
3. Paste into Firebase Console Rules tab
4. Publish rules

---

## 📂 File Organization

### Important Files

- `main.dart` - App entry point
- `lib/core/constants/app_constants.dart` - Colors, strings
- `lib/core/theme/app_theme.dart` - UI theme
- `lib/data/models/models.dart` - Data models
- `lib/data/services/firebase_service.dart` - Firebase ops
- `lib/presentation/providers/app_providers.dart` - State

### Add Your Files

- `lib/core/utils/validators.dart` - Input validation
- `lib/core/utils/formatters.dart` - Data formatting
- `lib/domain/entities/` - Domain entities
- `lib/domain/usecases/` - Business logic
- `lib/presentation/screens/*/` - More screens
- `lib/presentation/widgets/` - More widgets

---

## 🔧 Common Tasks

### Add New Screen

```dart
// 1. Create file: lib/presentation/screens/my_feature/my_screen.dart
// 2. Create StatelessWidget or ConsumerWidget
// 3. Add route in main.dart:
routes: {
  '/my_route': (context) => const MyScreen(),
}
// 4. Navigate: Navigator.pushNamed(context, '/my_route');
```

### Add New Provider

```dart
// 1. Add to lib/presentation/providers/app_providers.dart
final myProvider = FutureProvider((ref) async {
  // Fetch or compute data
  return data;
});

// 2. Use in widget:
final data = ref.watch(myProvider);
```

### Add New Widget

```dart
// 1. Add to lib/presentation/widgets/custom_widgets.dart
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

### Query Firestore

```dart
// In FirebaseService
Future<List<IssueModel>> getIssuesByCategory(String category) async {
  final snapshot = await _firestore
      .collection('issues')
      .where('category', isEqualTo: category)
      .get();
  return snapshot.docs.map((doc) => IssueModel.fromFirestore(doc)).toList();
}
```

---

## 🎨 Styling Guide

### Colors

```dart
import 'package:project_og/core/constants/app_constants.dart';

Text(
  'Hello',
  style: TextStyle(color: AppColors.primary),
)
```

### Buttons

```dart
CustomButton(
  label: 'Submit',
  onPressed: () {},
)

OutlineButton(
  label: 'Cancel',
  onPressed: () {},
)
```

### Cards

```dart
CustomCard(
  child: Text('Content'),
  onTap: () {},
)
```

### Text Fields

```dart
CustomTextField(
  label: 'Title',
  hintText: 'Enter title...',
  validator: (value) {
    if (value?.isEmpty ?? true) return 'Required';
    return null;
  },
)
```

---

## 🔍 Debugging Tips

### Enable Verbose Logging

```bash
flutter run -v
```

### Check Firebase Errors

- Open Android Studio Logcat
- Filter by "Firebase" or "Firestore"
- Check error messages

### Check Network Issues

```bash
flutter run --profile
# Then use DevTools → Network tab
```

### Check Firestore Rules

- Go to Firebase Console
- Firestore → Rules
- Check rules syntax
- Look at security rules tests

---

## 📱 Running on Devices

### Android

```bash
# List devices
flutter devices

# Run on specific device
flutter run -d <device_id>

# Build release APK
flutter build apk --release
```

### iOS

```bash
# List devices
flutter devices

# Run on device
flutter run -d <device_id>

# Build release IPA
flutter build ios --release
```

---

## 🧪 Testing

### Run All Tests

```bash
flutter test
```

### Run Specific Test

```bash
flutter test test/widget_test.dart
```

### Run with Coverage

```bash
flutter test --coverage
```

---

## 📊 Performance Tips

### Check Performance

```bash
flutter run --profile
# Open DevTools in browser
```

### Optimize Lists

```dart
// ✅ Good: ListView.builder
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(items[index]),
)

// ❌ Bad: ListView with all items
ListView(children: items.map((i) => ItemWidget(i)).toList())
```

### Cache Images

```dart
CachedNetworkImage(
  imageUrl: 'https://...',
  cacheManager: CacheManager.instance,
)
```

---

## 🐛 Common Issues & Fixes

### Issue: Firebase not initializing

```dart
// Fix: Call WidgetsFlutterBinding first
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp();
```

### Issue: Firestore rules rejecting queries

```
// Fix: Check user authentication and role
// Verify: isAuthenticated() && (isCurrentUser || isAdmin)
```

### Issue: Images not loading

```
// Fix: Check Firebase Storage rules
// Allow public read for issue images
allow read: if request.auth != null;
```

### Issue: Real-time updates not working

```dart
// Fix: Use StreamBuilder or StreamProvider
ref.watch(chatMessagesProvider(chatId))
```

---

## 📚 Documentation Map

| Topic           | File                         |
| --------------- | ---------------------------- |
| Quick Start     | README.md                    |
| Architecture    | ARCHITECTURE_GUIDE.md        |
| Implementation  | IMPLEMENTATION_GUIDE.md      |
| Advanced        | ADVANCED_FEATURES.md         |
| Database Schema | firebase/FIRESTORE_SCHEMA.md |
| This File       | QUICK_REFERENCE.md           |

---

## 🔗 Useful Links

- [Flutter Docs](https://flutter.dev/docs)
- [Firebase Flutter](https://firebase.flutter.dev)
- [Riverpod](https://riverpod.dev)
- [Material Design](https://material.io)
- [Firebase Console](https://console.firebase.google.com)
- [Pub.dev](https://pub.dev)

---

## 🎯 Development Workflow

### Daily Workflow

1. `flutter pub get` - Update dependencies
2. `flutter run` - Start development
3. Make changes
4. Hot reload: `r` key
5. Run tests: `flutter test`
6. Commit changes

### Before Deployment

1. `flutter analyze` - Check for errors
2. `flutter test` - Run all tests
3. `flutter build apk --release` - Build release
4. Test on real device
5. Verify Firestore rules
6. Check error tracking

---

## 💡 Pro Tips

1. **Use Ctrl+Space** in IDE for autocompletion
2. **Use `ref.watch` for providers** to rebuild on changes
3. **Use `ref.listen` for side effects** like navigation
4. **Create indexes** for complex Firestore queries
5. **Use StreamProvider** for real-time updates
6. **Cache images** to improve performance
7. **Use pagination** for large datasets
8. **Enable offline support** with Firestore persistence

---

## 📞 Getting Help

1. **Check documentation** - ARCHITECTURE_GUIDE.md
2. **Search error message** - Firebase/Flutter docs
3. **Check Firestore rules** - Firebase Console
4. **Enable verbose logging** - `flutter run -v`
5. **Check network tab** - DevTools

---

## 🚀 Ready to Start?

1. ✅ Read README.md
2. ✅ Follow IMPLEMENTATION_GUIDE.md
3. ✅ Configure firebase_options.dart
4. ✅ Run `flutter run`
5. ✅ Start coding!

**Good luck! 🎉**

---

**Last Updated:** 2024
**Version:** 1.0
**Status:** Ready for Development
