import 'package:material_ui/material_ui.dart';

import 'data/progress_store.dart';
import 'features/shell/app_shell.dart';
import 'features/welcome/welcome_screen.dart';

const brandGreen = Color(0xFF17483D);
const canvasColor = Color(0xFFF6F6F0);
const inkColor = Color(0xFF202A27);
const mutedColor = Color(0xFF68736F);

class FresherforgeBootstrap extends StatefulWidget {
  const FresherforgeBootstrap({super.key});

  @override
  State<FresherforgeBootstrap> createState() => _FresherforgeBootstrapState();
}

class _FresherforgeBootstrapState extends State<FresherforgeBootstrap> {
  late Future<ProgressStore> _storeLoad;

  @override
  void initState() {
    super.initState();
    _storeLoad = ProgressStore.load();
  }

  void _retry() {
    setState(() => _storeLoad = ProgressStore.load());
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fresherforge',
      debugShowCheckedModeBanner: false,
      theme: _appTheme,
      home: FutureBuilder<ProgressStore>(
        future: _storeLoad,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _StartupError(
              message: snapshot.error.toString(),
              onRetry: _retry,
            );
          }
          if (!snapshot.hasData) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator(color: brandGreen)),
            );
          }
          return FresherforgeApp(store: snapshot.data!);
        },
      ),
    );
  }
}

class FresherforgeApp extends StatefulWidget {
  const FresherforgeApp({super.key, required this.store});

  final ProgressStore store;

  @override
  State<FresherforgeApp> createState() => _FresherforgeAppState();
}

class _FresherforgeAppState extends State<FresherforgeApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fresherforge',
      debugShowCheckedModeBanner: false,
      theme: _appTheme,
      home: widget.store.hasEntered
          ? AppShell(store: widget.store)
          : WelcomeScreen(
              onContinue: () async {
                await widget.store.markEntered();
                if (mounted) setState(() {});
              },
            ),
    );
  }
}

final _appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: brandGreen,
    primary: brandGreen,
    surface: canvasColor,
  ),
  scaffoldBackgroundColor: canvasColor,
  appBarTheme: const AppBarTheme(
    backgroundColor: canvasColor,
    foregroundColor: inkColor,
    elevation: 0,
    centerTitle: false,
  ),
  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: const BorderSide(color: Color(0xFFE9EAE4)),
    ),
  ),
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.white,
    indicatorColor: const Color(0xFFDCEBE4),
    labelTextStyle: WidgetStateProperty.resolveWith((states) {
      return TextStyle(
        fontSize: 12,
        fontWeight: states.contains(WidgetState.selected)
            ? FontWeight.w700
            : FontWeight.w500,
      );
    }),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: brandGreen,
      foregroundColor: Colors.white,
      minimumSize: const Size(0, 52),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      textStyle: const TextStyle(fontWeight: FontWeight.w700),
    ),
  ),
  textTheme: const TextTheme(
    headlineMedium: TextStyle(
      color: inkColor,
      fontSize: 30,
      height: 1.15,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.8,
    ),
    headlineSmall: TextStyle(
      color: inkColor,
      fontSize: 23,
      height: 1.2,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.4,
    ),
    titleLarge: TextStyle(
      color: inkColor,
      fontSize: 18,
      fontWeight: FontWeight.w700,
    ),
    bodyLarge: TextStyle(color: inkColor, height: 1.45),
    bodyMedium: TextStyle(color: mutedColor, height: 1.45),
  ),
);

class _StartupError extends StatelessWidget {
  const _StartupError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.cloud_off_outlined,
                    color: brandGreen,
                    size: 40,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Fresherforge could not load your local data.',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 10),
                  Text(message, style: const TextStyle(color: mutedColor)),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: onRetry,
                    child: const Text('Try again'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PagePadding extends StatelessWidget {
  const PagePadding({super.key, required this.child, this.bottom = 28});

  final Widget child;
  final double bottom;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 12, 20, bottom),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: child,
          ),
        ),
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        if (action != null)
          TextButton(onPressed: onAction, child: Text(action!)),
      ],
    );
  }
}

class PillLabel extends StatelessWidget {
  const PillLabel(
    this.label, {
    super.key,
    this.color = const Color(0xFFE8F0EA),
    this.foreground = brandGreen,
  });

  final String label;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
