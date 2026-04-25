import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/models.dart';
import '../../data/repositories/repositories.dart';
import '../../data/services/firebase_service.dart';

// Firebase Service Provider
final firebaseServiceProvider = Provider((ref) => FirebaseService());

// Repositories
final authRepositoryProvider = Provider((ref) {
  final firebaseService = ref.watch(firebaseServiceProvider);
  return AuthRepository(firebaseService);
});

final userRepositoryProvider = Provider((ref) {
  final firebaseService = ref.watch(firebaseServiceProvider);
  return UserRepository(firebaseService);
});

final issueRepositoryProvider = Provider((ref) {
  final firebaseService = ref.watch(firebaseServiceProvider);
  return IssueRepository(firebaseService);
});

final chatRepositoryProvider = Provider((ref) {
  final firebaseService = ref.watch(firebaseServiceProvider);
  return ChatRepository(firebaseService);
});

final notificationRepositoryProvider = Provider((ref) {
  final firebaseService = ref.watch(firebaseServiceProvider);
  return NotificationRepository(firebaseService);
});

final districtRepositoryProvider = Provider((ref) {
  final firebaseService = ref.watch(firebaseServiceProvider);
  return DistrictRepository(firebaseService);
});

final analyticsRepositoryProvider = Provider((ref) {
  final firebaseService = ref.watch(firebaseServiceProvider);
  return AnalyticsRepository(firebaseService);
});

// Auth State Providers
final isAuthenticatedProvider = StreamProvider<bool>((ref) {
  final authRepo = ref.watch(authRepositoryProvider);
  return authRepo.isAuthenticated;
});

final currentUserIdProvider = Provider<String?>((ref) {
  final authRepo = ref.watch(authRepositoryProvider);
  return authRepo.currentUserId;
});

// User State Providers
class UserNotifier extends StateNotifier<UserModel?> {
  final UserRepository _userRepository;
  final String? _userId;

  UserNotifier(this._userRepository, this._userId) : super(null) {
    if (_userId != null) {
      _loadUser();
    }
  }

  Future<void> _loadUser() async {
    if (_userId != null) {
      state = await _userRepository.getUser(_userId!);
    }
  }

  Future<void> updateUser(UserModel user) async {
    await _userRepository.updateUser(user);
    state = user;
  }
}

final currentUserProvider =
    StateNotifierProvider.family<UserNotifier, UserModel?, String?>((
  ref,
  userId,
) {
  final userRepository = ref.watch(userRepositoryProvider);
  return UserNotifier(userRepository, userId);
});

final currentUserStreamProvider = StreamProvider<UserModel?>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return Stream.value(null);

  final userRepository = ref.watch(userRepositoryProvider);
  return userRepository.getUserStream(userId);
});

// Issue State Providers
final userIssuesProvider = StreamProvider<List<IssueModel>>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return Stream.value([]);

  final issueRepository = ref.watch(issueRepositoryProvider);
  return issueRepository.getUserIssuesStream(userId);
});

final recentIssuesProvider = StreamProvider<List<IssueModel>>((ref) {
  final issueRepository = ref.watch(issueRepositoryProvider);
  return issueRepository.getRecentIssuesStream(limit: 10);
});

final issueProvider = FutureProvider.family<IssueModel?, String>((
  ref,
  issueId,
) async {
  final issueRepository = ref.watch(issueRepositoryProvider);
  return issueRepository.getIssue(issueId);
});

// Search Provider
class SearchNotifier extends StateNotifier<AsyncValue<List<IssueModel>>> {
  final IssueRepository _issueRepository;

  SearchNotifier(this._issueRepository) : super(const AsyncValue.data([]));

  Future<void> searchIssues(String query) async {
    if (query.isEmpty) {
      state = const AsyncValue.data([]);
      return;
    }

    state = const AsyncValue.loading();
    try {
      final results = await _issueRepository.searchIssues(query);
      state = AsyncValue.data(results);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

final searchProvider =
    StateNotifierProvider<SearchNotifier, AsyncValue<List<IssueModel>>>((ref) {
  final issueRepository = ref.watch(issueRepositoryProvider);
  return SearchNotifier(issueRepository);
});

// Chat State Providers
final userChatsProvider = StreamProvider<List<ChatModel>>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return Stream.value([]);

  final chatRepository = ref.watch(chatRepositoryProvider);
  return chatRepository.getUserChatsStream(userId);
});

final adminChatsProvider = StreamProvider.family<List<ChatModel>, String>((
  ref,
  adminId,
) {
  final chatRepository = ref.watch(chatRepositoryProvider);
  return chatRepository.getAdminChatsStream(adminId);
});

final chatMessagesProvider = StreamProvider.family<List<MessageModel>, String>((
  ref,
  chatId,
) {
  final chatRepository = ref.watch(chatRepositoryProvider);
  return chatRepository.getMessagesStream(chatId);
});

// Notification State Providers
final userNotificationsProvider = StreamProvider<List<NotificationModel>>((
  ref,
) {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return Stream.value([]);

  final notificationRepository = ref.watch(notificationRepositoryProvider);
  return notificationRepository.getUserNotificationsStream(userId);
});

// District Provider
final districtsProvider = FutureProvider<List<DistrictModel>>((ref) async {
  final districtRepository = ref.watch(districtRepositoryProvider);
  return districtRepository.getDistricts();
});

// Analytics Provider
final analyticsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final analyticsRepository = ref.watch(analyticsRepositoryProvider);
  return analyticsRepository.getAnalytics();
});

// UI State Providers
final isLoadingProvider = StateProvider<bool>((ref) => false);
final errorMessageProvider = StateProvider<String?>((ref) => null);
final userRoleProvider = StateProvider<String?>((ref) => null);
