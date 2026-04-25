import '../models/models.dart';
import '../services/firebase_service.dart';

class AuthRepository {
  final FirebaseService _firebaseService;

  AuthRepository(this._firebaseService);

  Future<bool> signUp(
    String email,
    String password,
    UserModel userModel,
  ) async {
    try {
      final userCredential = await _firebaseService.signUp(email, password);
      final user = UserModel(
        id: userCredential.user!.uid,
        email: email,
        name: userModel.name,
        phone: userModel.phone,
        role: userModel.role,
        district: userModel.district,
        isActive: true,
        createdAt: DateTime.now(),
      );
      await _firebaseService.createUser(user);
      return true;
    } catch (e) {
      print('Signup error: $e');
      return false;
    }
  }

  Future<bool> signIn(String email, String password) async {
    try {
      await _firebaseService.signIn(email, password);
      return true;
    } catch (e) {
      print('Signin error: $e');
      return false;
    }
  }

  Future<void> signOut() async {
    await _firebaseService.signOut();
  }

  Future<void> resetPassword(String email) async {
    await _firebaseService.resetPassword(email);
  }

  Stream<bool> get isAuthenticated =>
      _firebaseService.authStateChanges.map((user) => user != null);

  String? get currentUserId => _firebaseService.currentUser?.uid;
}

class UserRepository {
  final FirebaseService _firebaseService;

  UserRepository(this._firebaseService);

  Future<UserModel?> getUser(String userId) async {
    return await _firebaseService.getUser(userId);
  }

  Future<void> updateUser(UserModel user) async {
    await _firebaseService.updateUser(user);
  }

  Stream<UserModel?> getUserStream(String userId) {
    return _firebaseService.getUserStream(userId);
  }

  Future<List<UserModel>> getAllUsers() async {
    return await _firebaseService.getAllUsers();
  }
}

class IssueRepository {
  final FirebaseService _firebaseService;

  IssueRepository(this._firebaseService);

  Future<String> createIssue(IssueModel issue) async {
    return await _firebaseService.createIssue(issue);
  }

  Future<IssueModel?> getIssue(String issueId) async {
    return await _firebaseService.getIssue(issueId);
  }

  Future<void> updateIssue(IssueModel issue) async {
    await _firebaseService.updateIssue(issue);
  }

  Future<void> updateIssueStatus(String issueId, String status) async {
    final issue = await getIssue(issueId);
    if (issue != null) {
      final updatedIssue = IssueModel(
        id: issue.id,
        userId: issue.userId,
        adminId: issue.adminId,
        title: issue.title,
        description: issue.description,
        category: issue.category,
        district: issue.district,
        status: status,
        priority: issue.priority,
        imageUrls: issue.imageUrls,
        adminReply: issue.adminReply,
        createdAt: issue.createdAt,
        updatedAt: DateTime.now(),
        resolvedAt: status == 'resolved' || status == 'closed'
            ? DateTime.now()
            : issue.resolvedAt,
        views: issue.views,
        tags: issue.tags,
        latitude: issue.latitude,
        longitude: issue.longitude,
      );
      await _firebaseService.updateIssue(updatedIssue);
    }
  }

  Future<void> addAdminReply(
    String issueId,
    String adminId,
    String reply,
  ) async {
    final issue = await getIssue(issueId);
    if (issue != null) {
      final updatedIssue = IssueModel(
        id: issue.id,
        userId: issue.userId,
        adminId: adminId,
        title: issue.title,
        description: issue.description,
        category: issue.category,
        district: issue.district,
        status: issue.status,
        priority: issue.priority,
        imageUrls: issue.imageUrls,
        adminReply: reply,
        createdAt: issue.createdAt,
        updatedAt: DateTime.now(),
        resolvedAt: issue.resolvedAt,
        views: issue.views,
        tags: issue.tags,
        latitude: issue.latitude,
        longitude: issue.longitude,
      );
      await _firebaseService.updateIssue(updatedIssue);
    }
  }

  Stream<List<IssueModel>> getUserIssuesStream(String userId) {
    return _firebaseService.getUserIssuesStream(userId);
  }

  Stream<List<IssueModel>> getRecentIssuesStream({int limit = 10}) {
    return _firebaseService.getRecentIssuesStream(limit: limit);
  }

  Future<List<IssueModel>> searchIssues(String query) async {
    return await _firebaseService.searchIssues(query);
  }
}

class ChatRepository {
  final FirebaseService _firebaseService;

  ChatRepository(this._firebaseService);

  Future<String> createChat(ChatModel chat) async {
    return await _firebaseService.createChat(chat);
  }

  Future<ChatModel?> getChat(String chatId) async {
    return await _firebaseService.getChat(chatId);
  }

  Stream<List<ChatModel>> getUserChatsStream(String userId) {
    return _firebaseService.getUserChatsStream(userId);
  }

  Stream<List<ChatModel>> getAdminChatsStream(String adminId) {
    return _firebaseService.getAdminChatsStream(adminId);
  }

  Future<String> sendMessage(MessageModel message) async {
    return await _firebaseService.sendMessage(message);
  }

  Stream<List<MessageModel>> getMessagesStream(String chatId) {
    return _firebaseService.getMessagesStream(chatId);
  }
}

class NotificationRepository {
  final FirebaseService _firebaseService;

  NotificationRepository(this._firebaseService);

  Future<String> createNotification(NotificationModel notification) async {
    return await _firebaseService.createNotification(notification);
  }

  Stream<List<NotificationModel>> getUserNotificationsStream(String userId) {
    return _firebaseService.getUserNotificationsStream(userId);
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    await _firebaseService.markNotificationAsRead(notificationId);
  }
}

class DistrictRepository {
  final FirebaseService _firebaseService;

  DistrictRepository(this._firebaseService);

  Future<List<DistrictModel>> getDistricts() async {
    return await _firebaseService.getDistricts();
  }
}

class AnalyticsRepository {
  final FirebaseService _firebaseService;

  AnalyticsRepository(this._firebaseService);

  Future<Map<String, dynamic>> getAnalytics() async {
    return await _firebaseService.getAnalytics();
  }
}
