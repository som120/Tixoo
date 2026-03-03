import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/discover/screens/discover_screen.dart';
import 'features/event_detail/screens/event_detail_screen.dart';
import 'features/home/screens/home_screen.dart';
import 'shared/widgets/custom_bottom_nav_bar.dart';

void main() {
  runApp(const TixooApp());
}

/// Root of the Tixoo event booking app.
class TixooApp extends StatelessWidget {
  const TixooApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tixoo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainShell(),
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/event-detail':
            return MaterialPageRoute(
              builder: (_) => const EventDetailScreen(),
              settings: settings,
            );
          default:
            return MaterialPageRoute(builder: (_) => const MainShell());
        }
      },
    );
  }
}

/// Main shell with bottom navigation bar.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const _screens = <Widget>[HomeScreen(), DiscoverScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          // Only handle implemented tabs (0 and 1)
          if (index <= 1) {
            setState(() => _currentIndex = index);
          }
        },
      ),
    );
  }
}
