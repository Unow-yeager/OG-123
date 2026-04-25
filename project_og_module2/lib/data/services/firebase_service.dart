import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../models/models.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();

  late final FirebaseAuth _auth;
  late final FirebaseFirestore _firestore;
  late final FirebaseStorage _storage;
  late final FirebaseMessaging _messaging;

  factory FirebaseService() {
    return _instance;
  }

  FirebaseService._internal() {
    _auth = FirebaseAuth.instance;
    _firestore = FirebaseFirestore.instance;
    _storage = FirebaseStorage.instance;
    _messaging = FirebaseMessaging.instance;
  }

  // Auth Services
  Future<UserCredential> signUp(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> signIn(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // User Services
  Future<void> createUser(UserModel user) async {
    await _firestore.collection('users').doc(user.id).set(user.toFirestore());
  }

  Future<UserModel?> getUser(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      if (doc.exists) {
        return UserModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error fetching user: $e');
      return null;
    }
  }

  Future<void> updateUser(UserModel user) async {
    await _firestore
        .collection('users')
        .doc(user.id)
        .update(user.toFirestore());
  }

  Stream<UserModel?> getUserStream(String userId) {
    return _firestore.collection('users').doc(userId).snapshots().map((doc) {
      if (doc.exists) {
        return UserModel.fromFirestore(doc);
      }
      return null;
    });
  }

  // Issue Services
  Future<String> createIssue(IssueModel issue) async {
    final docRef =
        await _firestore.collection('issues').add(issue.toFirestore());
    return docRef.id;
  }

  Future<IssueModel?> getIssue(String issueId) async {
    try {
      final doc = await _firestore.collection('issues').doc(issueId).get();
      if (doc.exists) {
        return IssueModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error fetching issue: $e');
      return null;
    }
  }

  Future<void> updateIssue(IssueModel issue) async {
    await _firestore
        .collection('issues')
        .doc(issue.id)
        .update(issue.toFirestore());
  }

  Stream<List<IssueModel>> getUserIssuesStream(String userId) {
    return _firestore
        .collection('issues')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => IssueModel.fromFirestore(doc)).toList();
    });
  }

  Stream<List<IssueModel>> getRecentIssuesStream({int limit = 10}) {
    return _firestore
        .collection('issues')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => IssueModel.fromFirestore(doc)).toList();
    });
  }

  Future<List<IssueModel>> searchIssues(String query) async {
    try {
      final snapshot = await _firestore
          .collection('issues')
          .where('title', isGreaterThanOrEqualTo: query)
          .where('title', isLessThan: query + 'z')
          .get();
      return snapshot.docs.map((doc) => IssueModel.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error searching issues: $e');
      return [];
    }
  }

  // Chat Services
  Future<String> createChat(ChatModel chat) async {
    final docRef = await _firestore.collection('chats').add(chat.toFirestore());
    return docRef.id;
  }

  Future<ChatModel?> getChat(String chatId) async {
    try {
      final doc = await _firestore.collection('chats').doc(chatId).get();
      if (doc.exists) {
        return ChatModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error fetching chat: $e');
      return null;
    }
  }

  Stream<List<ChatModel>> getUserChatsStream(String userId) {
    return _firestore
        .collection('chats')
        .where('userId', isEqualTo: userId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => ChatModel.fromFirestore(doc)).toList();
    });
  }

  Stream<List<ChatModel>> getAdminChatsStream(String adminId) {
    return _firestore
        .collection('chats')
        .where('adminId', isEqualTo: adminId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => ChatModel.fromFirestore(doc)).toList();
    });
  }

  // Message Services
  Future<String> sendMessage(MessageModel message) async {
    final docRef = await _firestore
        .collection('chats')
        .doc(message.chatId)
        .collection('messages')
        .add(message.toFirestore());

    // Update chat's last message
    await _firestore.collection('chats').doc(message.chatId).update({
      'lastMessage': message.content,
      'lastMessageTime': Timestamp.fromDate(message.timestamp),
    });

    return docRef.id;
  }

  Stream<List<MessageModel>> getMessagesStream(String chatId) {
    return _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => MessageModel.fromFirestore(doc))
          .toList();
    });
  }

  // Notification Services
  Future<String> createNotification(NotificationModel notification) async {
    final docRef = await _firestore
        .collection('notifications')
        .add(notification.toFirestore());
    return docRef.id;
  }

  Stream<List<NotificationModel>> getUserNotificationsStream(String userId) {
    return _firestore
        .collection('notifications')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .limit(20)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => NotificationModel.fromFirestore(doc))
          .toList();
    });
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    await _firestore.collection('notifications').doc(notificationId).update({
      'isRead': true,
    });
  }

  // Storage Services
  Future<String> uploadFile(
    String path,
    List<int> fileBytes,
    String fileName,
  ) async {
    try {
      final ref = _storage.ref(path).child(fileName);
      await ref.putData(fileBytes as Uint8List);
      return await ref.getDownloadURL();
    } catch (e) {
      print('Error uploading file: $e');
      rethrow;
    }
  }

  Future<void> deleteFile(String fileUrl) async {
    try {
      await _storage.refFromURL(fileUrl).delete();
    } catch (e) {
      print('Error deleting file: $e');
    }
  }

  // FCM Services
  Future<void> initFCM() async {
    await _messaging.requestPermission();
    final token = await _messaging.getToken();
    print('FCM Token: $token');
  }

  Stream<RemoteMessage> get onMessageStream => FirebaseMessaging.onMessage;
  Stream<RemoteMessage> get onMessageOpenedApp =>
      FirebaseMessaging.onMessageOpenedApp;

  // District Services
  Future<List<DistrictModel>> getDistricts() async {
    try {
      final snapshot = await _firestore.collection('districts').get();
      return snapshot.docs
          .map((doc) => DistrictModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      print('Error fetching districts: $e');
      return [];
    }
  }

  // Analytics
  Future<Map<String, dynamic>> getAnalytics() async {
    try {
      final issueCounts = await _firestore.collection('issues').count().get();
      final totalUsers = await _firestore.collection('users').count().get();

      return {'totalIssues': issueCounts.count, 'totalUsers': totalUsers.count};
    } catch (e) {
      print('Error fetching analytics: $e');
      return {};
    }
  }

  // Admin Services
  Future<List<UserModel>> getAllUsers() async {
    try {
      final snapshot = await _firestore.collection('users').get();
      return snapshot.docs.map((doc) => UserModel.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error fetching users: $e');
      return [];
    }
  }

  Future<void> logAdminAction(
    String adminId,
    String action,
    Map<String, dynamic> details,
  ) async {
    await _firestore.collection('admin_logs').add({
      'adminId': adminId,
      'action': action,
      'details': details,
      'timestamp': Timestamp.now(),
    });
  }
}
