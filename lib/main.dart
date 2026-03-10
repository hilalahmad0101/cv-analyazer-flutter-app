import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_manager.dart';
import 'core/services/auth_service.dart';
import 'core/services/firebase_initializer.dart';
import 'features/splash/presentation/pages/splash_page.dart';

void main() async {
  await FirebaseInitializer.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => ThemeManager()),
      ],
      child: ListenableBuilder(
        listenable: ThemeManager(),
        builder: (context, child) {
          return MaterialApp(
            title: 'SmartCV Analyzer',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeManager().themeMode,
            home: const SplashPage(),
          );
        },
      ),
    );
  }
}
