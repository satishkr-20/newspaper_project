import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/auth_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DailyNewspaperApp());
}

class DailyNewspaperApp extends StatelessWidget {
  const DailyNewspaperApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'The Daily Chronicle',
        theme: AppTheme.light,
        home: const AuthPage(),
      );
}
