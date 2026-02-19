import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_config.dart';
import 'theme/app_theme.dart';
import 'widgets/convex_notched_rectangle.dart';
import 'screens/home_screen.dart';
import 'screens/identify_screen.dart';
import 'screens/result_screen.dart';
import 'screens/history_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarContrastEnforced: true,
    ),
  );
  runApp(const IdentifierApp());
}

class IdentifierApp extends StatelessWidget {
  const IdentifierApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: '/',
      routes: {
        '/': (context) => const MainShell(),
        '/identify': (context) => const IdentifyScreen(),
        '/result': (context) => const ResultScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const _tabs = [
    _Tab(screen: HomeScreen(), label: 'Home', icon: Icons.home_rounded),
    _Tab(screen: HistoryScreen(), label: 'History', icon: Icons.history_rounded),
  ];

  void _onItemTapped(int index) {
    setState(() => _currentIndex = index);
  }

  void _onIdentifyTap(BuildContext context) {
    Navigator.of(context).pushNamed('/identify');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _tabs.map((t) => t.screen).toList(),
      ),
      extendBody: true,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onIdentifyTap(context),
        backgroundColor: colorScheme.primary,
        elevation: 6,
        shape: const CircleBorder(),
        child: Icon(
          Icons.camera_alt_rounded,
          color: colorScheme.onPrimary,
          size: 28,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero,
        color: AppConfig.navBarColor,
        surfaceTintColor: Colors.transparent,
        shape: const ConvexNotchedRectangle(),
        notchMargin: 8,
        elevation: 8,
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          height: 88,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0),
              const SizedBox(width: 72),
              _buildNavItem(1),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final tab = _tabs[index];
    final selected = _currentIndex == index;
    final color = selected
        ? Theme.of(context).colorScheme.primary
        : AppConfig.navBarOnColor;
    return Expanded(
      child: InkWell(
        onTap: () => _onItemTapped(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(tab.icon, size: 26, color: color),
            const SizedBox(height: 4),
            Text(
              tab.label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: color,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tab {
  const _Tab({
    required this.screen,
    required this.label,
    required this.icon,
  });
  final Widget screen;
  final String label;
  final IconData icon;
}
