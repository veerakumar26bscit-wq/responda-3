import 'package:material_ui/material_ui.dart';

import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/splash_screen.dart';
import 'services/progress_service.dart';
import 'theme/app_theme.dart';

class RespondaApp extends StatefulWidget {
  const RespondaApp({super.key, this.showSplash = true});

  final bool showSplash;

  @override
  State<RespondaApp> createState() => _RespondaAppState();
}

class _RespondaAppState extends State<RespondaApp> {
  int _selectedIndex = 0;
  late bool _showSplash;

  @override
  void initState() {
    super.initState();
    _showSplash = widget.showSplash;
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(onCalculate: () => setState(() => _selectedIndex = 1)),
      const GuideScreen(),
      const QuizScreen(),
      const ProfileScreen(),
    ];

    return ListenableBuilder(
      listenable: ProgressService.instance,
      builder: (context, _) => MaterialApp(
        title: 'Responda',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ProgressService.instance.themeMode,
        home: _showSplash
            ? SplashScreen(
                onFinished: () => setState(() => _showSplash = false),
              )
            : Scaffold(
                body: IndexedStack(index: _selectedIndex, children: destinations),
                bottomNavigationBar: NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                  destinations: const [
                    NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                    NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Guides'),
                    NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'Quiz'),
                    NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
                  ],
                ),
              ),
      ),
    );
  }
}
