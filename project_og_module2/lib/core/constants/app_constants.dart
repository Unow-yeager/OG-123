import 'package:flutter/material.dart';

// App Colors
class AppColors {
  static const Color primary = Color(0xFF2563EB);
  static const Color primaryLight = Color(0xFFEFF6FF);
  static const Color secondary = Color(0xFF1E40AF);
  static const Color accent = Color(0xFFF59E0B);

  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFFBBF24);
  static const Color info = Color(0xFF3B82F6);

  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF3F4F6);

  static const Color text = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color border = Color(0xFFE5E7EB);
  static const Color divider = Color(0xFFF3F4F6);
}

// App Strings
class AppStrings {
  // Auth
  static const String login = 'Login';
  static const String signup = 'Sign Up';
  static const String logout = 'Logout';
  static const String forgotPassword = 'Forgot Password?';

  // Dashboard
  static const String dashboard = 'Dashboard';
  static const String welcome = 'Welcome';
  static const String recentIssues = 'Recent Issues';
  static const String quickActions = 'Quick Actions';
  static const String notifications = 'Notifications';
  static const String viewAll = 'View All';

  // Issues
  static const String reportIssue = 'Report an Issue';
  static const String issues = 'Issues';
  static const String issueTitle = 'Issue Title';
  static const String description = 'Description';
  static const String category = 'Category';
  static const String district = 'District';
  static const String status = 'Status';
  static const String priority = 'Priority';

  // Chat
  static const String chat = 'Chat';
  static const String message = 'Message';
  static const String sendMessage = 'Send Message';
  static const String noMessages = 'No messages yet';

  // Common
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String success = 'Success';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String search = 'Search';
}

// API Endpoints
class ApiEndpoints {
  static const String baseUrl = 'https://your-api.com';
  static const String users = '/users';
  static const String issues = '/issues';
  static const String chats = '/chats';
  static const String notifications = '/notifications';
}

// Issue Status
enum IssueStatus { open, inProgress, resolved, closed }

// Issue Priority
enum IssuePriority { low, medium, high, critical }

// User Roles
enum UserRole { admin, publicUser }

// Firestore Collections
class FirestoreCollections {
  static const String users = 'users';
  static const String issues = 'issues';
  static const String chats = 'chats';
  static const String messages = 'messages';
  static const String notifications = 'notifications';
  static const String districts = 'districts';
  static const String adminLogs = 'admin_logs';
}

// Time Constants
class TimeConstants {
  static const Duration chatRefreshInterval = Duration(seconds: 1);
  static const Duration notificationRefreshInterval = Duration(seconds: 5);
  static const Duration searchDebounce = Duration(milliseconds: 500);
}
