# Project OG - Module 2 (Core Platform)

> A production-ready Flutter + Firebase platform for public-admin interaction, issue tracking, and real-time communication.

## 📱 Overview

Project OG Module 2 is a comprehensive platform that enables:

- **Public Users** to report issues and communicate with administrators
- **Administrators** to manage issues, respond to users, and track analytics
- **Real-time** messaging and notifications
- **Analytics** and reporting capabilities
- **District-based** organization and management

---

## 🎯 Key Features

### Public User Features

- ✅ Issue reporting with images and location
- ✅ Real-time chat with administrators
- ✅ Issue status tracking
- ✅ Search and filter issues
- ✅ Notifications and updates
- ✅ Profile management

### Admin Features

- ✅ Dashboard with analytics
- ✅ Issue management and filtering
- ✅ Status updates and replies
- ✅ User management
- ✅ Announcement broadcasting
- ✅ Performance analytics
- ✅ Admin action logging

### Core Technologies

- **Frontend:** Flutter 3.x with Riverpod state management
- **Backend:** Firebase (Firestore, Auth, Storage, Messaging)
- **Architecture:** Clean Architecture with Repository Pattern
- **UI Framework:** Material Design 3

---

## 📁 Project Structure

```
project_og_module2/
├── lib/
│   ├── core/                    # Core functionality
│   │   ├── constants/           # App colors, strings, enums
│   │   ├── theme/              # Material Design theme
│   │   └── utils/              # Validators, formatters
│   ├── data/                    # Data layer
│   │   ├── models/             # Data models
│   │   ├── services/           # Firebase integration
│   │   └── repositories/       # Repository pattern
│   ├── domain/                  # Business logic (optional)
│   │   ├── entities/
│   │   └── usecases/
│   ├── presentation/            # UI layer
│   │   ├── providers/          # Riverpod providers
│   │   ├── screens/            # Full page views
│   │   └── widgets/            # Reusable components
│   ├── main.dart               # App entry point
│   └── firebase_options.dart   # Firebase config
├── firebase/                    # Firebase configuration
│   ├── firestore.rules         # Security rules
│   └── storage.rules           # Storage rules
├── ARCHITECTURE_GUIDE.md        # Detailed architecture
├── IMPLEMENTATION_GUIDE.md      # Step-by-step guide
├── ADVANCED_FEATURES.md         # Advanced features
├── pubspec.yaml                # Dependencies
└── README.md                   # This file
```

---

## 🚀 Quick Start

### Prerequisites

- Flutter 3.0+
- Dart 3.0+
- Firebase account
- Android Studio / XCode

### 1. Clone & Setup

```bash
git clone <repository>
cd project_og_module2
flutter pub get
```

### 2. Firebase Configuration

1. Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Add Android & iOS apps
3. Download configuration files:
   - `google-services.json` → `android/app/`
   - `GoogleService-Info.plist` → `ios/Runner/`
4. Copy security rules:
   - Firestore rules from `firebase/firestore.rules`
   - Storage rules from `firebase/storage.rules`

### 3. Run App

```bash
flutter run
```

---

## 📦 Dependencies

### Key Packages

```yaml
# Firebase
firebase_core: ^2.24.0
cloud_firestore: ^4.13.0
firebase_auth: ^4.15.0
firebase_messaging: ^14.7.0
firebase_storage: ^11.5.0

# State Management
flutter_riverpod: ^2.4.0

# UI
flutter_svg: ^2.0.7
cached_network_image: ^3.3.1

# Utilities
dio: ^5.3.1
intl: ^0.19.0
get_it: ^7.6.0
```

See `pubspec.yaml` for complete list.

---

## 🏗️ Architecture

### Layer Breakdown

#### Presentation Layer

- **Screens:** Full page views (Dashboard, Chat, etc.)
- **Widgets:** Reusable UI components
- **Providers:** State management with Riverpod

#### Data Layer

- **Models:** Data structures with serialization
- **Services:** Firebase operations
- **Repositories:** Abstract data access

#### Domain Layer (Optional)

- **Entities:** Pure business objects
- **Use Cases:** Business logic

### Design Pattern

- **Clean Architecture** for separation of concerns
- **Repository Pattern** for data abstraction
- **Riverpod** for reactive state management
- **Provider Pattern** for dependency injection

---

## 🔥 Firebase Schema

### Collections

- **users:** User profiles and metadata
- **issues:** Problem reports with tracking
- **chats:** Conversation threads
- **messages:** Chat messages (subcollection)
- **notifications:** User alerts
- **districts:** Geographic organization
- **admin_logs:** Audit trail

See `firebase/FIRESTORE_SCHEMA.md` for detailed schema.

---

## 🔐 Security

### Firestore Rules

- Public users can only access their own data
- Admins have full access
- Messages are protected
- Secure file uploads

### Storage Rules

- User profile images: Private with public read
- Issue images: Public read
- Chat media: Restricted to participants
- Admin exports: Admin only

See `firebase/firestore.rules` and `firebase/storage.rules`.

---

## 🎨 UI Components

### Custom Widgets

- **CustomAppBar:** Reusable app bar
- **CustomButton:** Primary action button
- **CustomCard:** Elevated card component
- **CustomTextField:** Styled text input
- **StatusBadge:** Status indicator
- **PriorityBadge:** Priority level display
- **EmptyState:** No data view

Location: `lib/presentation/widgets/custom_widgets.dart`

---

## 🔄 Data Flow

### State Management with Riverpod

```dart
// Example: Fetching user data
@override
Widget build(BuildContext context, WidgetRef ref) {
  final user = ref.watch(currentUserStreamProvider);

  return user.when(
    loading: () => const LoadingWidget(),
    error: (error, stack) => const ErrorWidget(),
    data: (user) => Text('Hello ${user?.name}'),
  );
}
```

### Real-time Updates

- StreamProviders for real-time data
- Firebase Listeners for database changes
- FCM for push notifications

---

## 📝 Screens Overview

### Dashboard Screen

- Welcome message
- Quick actions
- Recent issues
- Notifications preview
- Search functionality

### Issue Management

- **Report Issue Screen:** Create new issue
- **Issue List Screen:** View all issues
- **Issue Detail Screen:** Full issue view
- **Search Screen:** Find issues

### Chat System

- **Chat List Screen:** All conversations
- **Chat Screen:** Message conversation
- **Real-time** message updates
- **File sharing** support

### Admin Panel

- **Admin Dashboard:** Analytics overview
- **Issue Management:** Filter and update
- **User Management:** User controls
- **Analytics:** Detailed reports

---

## 🔍 Search & Query

### Firestore Indexing

Composite indexes for:

- User issues by date
- Issues by status and date
- Issues by category and district
- Chat messages by timestamp

### Query Optimization

- Filter at database level
- Limit results (pagination)
- Use indexes for complex queries
- Implement caching

---

## 📞 Real-time Chat

### Features

- One-to-one messaging
- Real-time updates via StreamBuilder
- Message timestamps
- Read receipts
- File sharing
- Typing indicators (optional)

### Implementation

```dart
// Messages stream
final messagesProvider = StreamProvider.family<List<MessageModel>, String>(
  (ref, chatId) => ref.watch(chatRepositoryProvider).getMessagesStream(chatId)
);
```

---

## 📬 Notifications

### Push Notifications

- Firebase Cloud Messaging
- Issue update alerts
- Admin reply notifications
- New announcement alerts

### In-app Notifications

- Toast messages
- Notification center
- Unread count badges

---

## 📊 Analytics

### Tracked Events

- Issue creation
- Issue updates
- Chat messages
- Admin actions
- User engagement

### Dashboard Metrics

- Total issues
- Resolution rate
- Average resolution time
- Issues by category
- Issues by district

---

## 🧪 Testing

### Unit Tests

```bash
flutter test
```

### Widget Tests

```bash
flutter test test/widget_test.dart
```

### Integration Tests

```bash
flutter test integration_test/
```

---

## 📈 Performance Tips

### Database Queries

✅ Filter at database level
✅ Use pagination for large lists
✅ Create appropriate indexes
❌ Avoid fetching all data

### Image Loading

✅ Use cached_network_image
✅ Compress before upload
✅ Lazy loading for lists
❌ Large uncompressed images

### State Management

✅ Use StreamProviders for real-time
✅ Implement local caching
✅ Avoid unnecessary rebuilds
❌ Watch entire collections

---

## 🚢 Deployment

### Android

```bash
flutter build apk --release
# Upload to Play Store
```

### iOS

```bash
flutter build ios --release
# Upload to App Store
```

### Pre-Deployment Checklist

- [ ] All tests passing
- [ ] Security audit completed
- [ ] Performance optimized
- [ ] Analytics configured
- [ ] Error tracking enabled
- [ ] Backup verified

---

## 📚 Documentation

- **ARCHITECTURE_GUIDE.md** - Detailed architecture & setup
- **IMPLEMENTATION_GUIDE.md** - Step-by-step implementation
- **ADVANCED_FEATURES.md** - AI, geo-location, analytics
- **firebase/FIRESTORE_SCHEMA.md** - Database schema

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit changes
4. Push to branch
5. Create Pull Request

---

## 📝 Code Style

### Naming Conventions

- Classes: `PascalCase`
- Functions/Variables: `camelCase`
- Constants: `camelCase` with `const`
- Private members: `_camelCase`

### Documentation

```dart
/// Brief description
///
/// Detailed explanation
/// Returns: What it returns
/// Throws: What exceptions
Future<T> functionName() async { }
```

---

## 🐛 Troubleshooting

### Common Issues

**Firebase not initializing:**

```dart
// Ensure WidgetsFlutterBinding is initialized
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp();
```

**Firestore rules rejecting requests:**

- Check user authentication
- Verify user role
- Review security rules
- Check document structure

**Images not loading:**

- Verify Firebase Storage rules
- Check image URLs
- Ensure internet connection
- Check image size

### Debug Mode

```bash
flutter run -v
# Enable verbose logging
```

---

## 📞 Support Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Riverpod Documentation](https://riverpod.dev)
- [Material Design](https://material.io/design)

---

## 📄 License

This project is licensed under the MIT License - see LICENSE file for details.

---

## 🎉 What's Next?

### Phase 2 Features (Future)

- [ ] AI-powered issue classification
- [ ] Geo-location mapping
- [ ] District heatmaps
- [ ] Advanced analytics
- [ ] Social features
- [ ] Mobile optimization

### Long-term Roadmap

- Offline support
- Video chat
- Advanced analytics ML
- Mobile app expansion
- Web platform

---

## 📞 Contact

For questions or support:

- 📧 Email: support@projectog.com
- 💬 Discord: [Join Server]
- 🐛 Issues: [GitHub Issues]

---

**Version:** 2.0.0  
**Last Updated:** 2024  
**Status:** Production Ready ✅

---

## Quick Navigation

- [Architecture Guide](./ARCHITECTURE_GUIDE.md)
- [Implementation Guide](./IMPLEMENTATION_GUIDE.md)
- [Advanced Features](./ADVANCED_FEATURES.md)
- [Firestore Schema](./firebase/FIRESTORE_SCHEMA.md)
- [Security Rules](./firebase/firestore.rules)

---

Made with ❤️ for better public-admin interaction.
