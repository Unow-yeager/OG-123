import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'firebase_options.dart';
import 'presentation/screens/dashboard/dashboard_screen.dart';
import 'presentation/screens/issues/report_issue_screen.dart';
import 'presentation/screens/chat/chat_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Project OG',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      home: const DashboardScreen(),
      routes: {
        '/dashboard': (context) => const DashboardScreen(),
        '/report_issue': (context) => const ReportIssueScreen(),
        '/chats': (context) => const ChatListScreen(),
      },
      onGenerateRoute: (settings) {
        // Handle dynamic routes
        if (settings.name == '/chat') {
          final chatId = settings.arguments as String;
          return MaterialPageRoute(
            builder: (context) => ChatScreen(chatId: chatId),
          );
        }
        if (settings.name == '/issue_detail') {
          final issueId = settings.arguments as String;
          return MaterialPageRoute(
            builder: (context) => IssueDetailScreen(issueId: issueId),
          );
        }
        return null;
      },
    );
  }
}

// Placeholder for Issue Detail Screen
class IssueDetailScreen extends StatelessWidget {
  final String issueId;

  const IssueDetailScreen({Key? key, required this.issueId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Issue Details')),
      body: Center(child: Text('Issue: $issueId')),
    );
  }
}
