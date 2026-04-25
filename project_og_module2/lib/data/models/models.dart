import 'package:cloud_firestore/cloud_firestore.dart';

// User Model
class UserModel {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String? profileImage;
  final String role; // 'admin' or 'public_user'
  final String? district;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? lastLogin;
  final Map<String, dynamic>? metadata;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    this.profileImage,
    required this.role,
    this.district,
    required this.isActive,
    required this.createdAt,
    this.lastLogin,
    this.metadata,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      phone: data['phone'],
      profileImage: data['profileImage'],
      role: data['role'] ?? 'public_user',
      district: data['district'],
      isActive: data['isActive'] ?? true,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      lastLogin: data['lastLogin'] != null
          ? (data['lastLogin'] as Timestamp).toDate()
          : null,
      metadata: data['metadata'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'name': name,
      'phone': phone,
      'profileImage': profileImage,
      'role': role,
      'district': district,
      'isActive': isActive,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastLogin': lastLogin != null ? Timestamp.fromDate(lastLogin!) : null,
      'metadata': metadata,
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? phone,
    String? profileImage,
    String? role,
    String? district,
    bool? isActive,
    DateTime? createdAt,
    DateTime? lastLogin,
    Map<String, dynamic>? metadata,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      role: role ?? this.role,
      district: district ?? this.district,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
      metadata: metadata ?? this.metadata,
    );
  }
}

// Issue Model
class IssueModel {
  final String id;
  final String userId;
  final String? adminId;
  final String title;
  final String description;
  final String category;
  final String district;
  final String status; // open, in_progress, resolved, closed
  final String priority; // low, medium, high, critical
  final List<String> imageUrls;
  final String? adminReply;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? resolvedAt;
  final int views;
  final List<String>? tags;
  final double? latitude;
  final double? longitude;

  IssueModel({
    required this.id,
    required this.userId,
    this.adminId,
    required this.title,
    required this.description,
    required this.category,
    required this.district,
    required this.status,
    required this.priority,
    this.imageUrls = const [],
    this.adminReply,
    required this.createdAt,
    this.updatedAt,
    this.resolvedAt,
    this.views = 0,
    this.tags,
    this.latitude,
    this.longitude,
  });

  factory IssueModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return IssueModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      adminId: data['adminId'],
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      category: data['category'] ?? '',
      district: data['district'] ?? '',
      status: data['status'] ?? 'open',
      priority: data['priority'] ?? 'medium',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      adminReply: data['adminReply'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] as Timestamp).toDate()
          : null,
      resolvedAt: data['resolvedAt'] != null
          ? (data['resolvedAt'] as Timestamp).toDate()
          : null,
      views: data['views'] ?? 0,
      tags: List<String>.from(data['tags'] ?? []),
      latitude: data['latitude'],
      longitude: data['longitude'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'adminId': adminId,
      'title': title,
      'description': description,
      'category': category,
      'district': district,
      'status': status,
      'priority': priority,
      'imageUrls': imageUrls,
      'adminReply': adminReply,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
      'resolvedAt': resolvedAt != null ? Timestamp.fromDate(resolvedAt!) : null,
      'views': views,
      'tags': tags,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}

// Message Model
class MessageModel {
  final String id;
  final String chatId;
  final String senderId;
  final String senderName;
  final String? senderImage;
  final String content;
  final List<String>? mediaUrls;
  final DateTime timestamp;
  final DateTime? readAt;
  final bool isEdited;
  final String? replyToMessageId;

  MessageModel({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.senderName,
    this.senderImage,
    required this.content,
    this.mediaUrls,
    required this.timestamp,
    this.readAt,
    this.isEdited = false,
    this.replyToMessageId,
  });

  factory MessageModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MessageModel(
      id: doc.id,
      chatId: data['chatId'] ?? '',
      senderId: data['senderId'] ?? '',
      senderName: data['senderName'] ?? '',
      senderImage: data['senderImage'],
      content: data['content'] ?? '',
      mediaUrls: List<String>.from(data['mediaUrls'] ?? []),
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      readAt: data['readAt'] != null
          ? (data['readAt'] as Timestamp).toDate()
          : null,
      isEdited: data['isEdited'] ?? false,
      replyToMessageId: data['replyToMessageId'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'chatId': chatId,
      'senderId': senderId,
      'senderName': senderName,
      'senderImage': senderImage,
      'content': content,
      'mediaUrls': mediaUrls,
      'timestamp': Timestamp.fromDate(timestamp),
      'readAt': readAt != null ? Timestamp.fromDate(readAt!) : null,
      'isEdited': isEdited,
      'replyToMessageId': replyToMessageId,
    };
  }
}

// Chat Model
class ChatModel {
  final String id;
  final String userId;
  final String adminId;
  final String issueId;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;
  final bool isActive;
  final DateTime createdAt;

  ChatModel({
    required this.id,
    required this.userId,
    required this.adminId,
    required this.issueId,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.isActive = true,
    required this.createdAt,
  });

  factory ChatModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ChatModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      adminId: data['adminId'] ?? '',
      issueId: data['issueId'] ?? '',
      lastMessage: data['lastMessage'] ?? '',
      lastMessageTime: (data['lastMessageTime'] as Timestamp).toDate(),
      unreadCount: data['unreadCount'] ?? 0,
      isActive: data['isActive'] ?? true,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'adminId': adminId,
      'issueId': issueId,
      'lastMessage': lastMessage,
      'lastMessageTime': Timestamp.fromDate(lastMessageTime),
      'unreadCount': unreadCount,
      'isActive': isActive,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}

// Notification Model
class NotificationModel {
  final String id;
  final String userId;
  final String title;
  final String message;
  final String type; // issue_update, admin_reply, announcement, new_message
  final String? relatedId;
  final bool isRead;
  final DateTime createdAt;
  final Map<String, dynamic>? data;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.message,
    required this.type,
    this.relatedId,
    this.isRead = false,
    required this.createdAt,
    this.data,
  });

  factory NotificationModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return NotificationModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      title: data['title'] ?? '',
      message: data['message'] ?? '',
      type: data['type'] ?? '',
      relatedId: data['relatedId'],
      isRead: data['isRead'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      data: data['data'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'title': title,
      'message': message,
      'type': type,
      'relatedId': relatedId,
      'isRead': isRead,
      'createdAt': Timestamp.fromDate(createdAt),
      'data': data,
    };
  }
}

// District Model
class DistrictModel {
  final String id;
  final String name;
  final String state;
  final int population;
  final int totalIssues;
  final int resolvedIssues;
  final double latitude;
  final double longitude;

  DistrictModel({
    required this.id,
    required this.name,
    required this.state,
    required this.population,
    required this.totalIssues,
    required this.resolvedIssues,
    required this.latitude,
    required this.longitude,
  });

  factory DistrictModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DistrictModel(
      id: doc.id,
      name: data['name'] ?? '',
      state: data['state'] ?? '',
      population: data['population'] ?? 0,
      totalIssues: data['totalIssues'] ?? 0,
      resolvedIssues: data['resolvedIssues'] ?? 0,
      latitude: data['latitude'] ?? 0.0,
      longitude: data['longitude'] ?? 0.0,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'state': state,
      'population': population,
      'totalIssues': totalIssues,
      'resolvedIssues': resolvedIssues,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
