import 'package:flutter/material.dart';

import 'screens/login_page.dart';
import 'screens/main_shell.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FoodShareApp());
}

class FoodShareApp extends StatefulWidget {
  const FoodShareApp({super.key});

  @override
  State<FoodShareApp> createState() => _FoodShareAppState();
}

class _FoodShareAppState extends State<FoodShareApp> {
  late final AppState _appState;

  @override
  void initState() {
    super.initState();
    _appState = AppState();
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      notifier: _appState,
      child: AnimatedBuilder(
        animation: _appState,
        builder: (context, _) => MaterialApp(
          title: 'FoodShare',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.buildTheme(_appState.themeOption),
          home: _appState.isLoggedIn
              ? const MainShell()
              : const LoginPage(),
        ),
      ),
    );
  }
}
