import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/signup_screen.dart';
import 'features/books/presentation/screens/books_list_screen.dart';
import 'features/books/presentation/screens/book_details_screen.dart';
import 'features/books/data/models/book_model.dart';
import 'features/history/presentation/screens/history_screen.dart';
import 'features/subscription/presentation/screens/subscription_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TODO: Initialize Firebase
  // await Firebase.initializeApp();

  // TODO: Initialize RevenueCat
  // await PaymentService().initialize();

  runApp(const BookSummaryApp());
}

class BookSummaryApp extends StatefulWidget {
  const BookSummaryApp({super.key});

  @override
  State<BookSummaryApp> createState() => _BookSummaryAppState();
}

class _BookSummaryAppState extends State<BookSummaryApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });

    // TODO: Save theme preference
    // SharedPreferences.getInstance().then((prefs) {
    //   prefs.setString('theme_mode', _themeMode.toString());
    // });
  }

  @override
  void initState() {
    super.initState();
    _loadThemePreference();
  }

  Future<void> _loadThemePreference() async {
    // TODO: Load saved theme preference
    // final prefs = await SharedPreferences.getInstance();
    // final themeModeString = prefs.getString('theme_mode');
    // if (themeModeString != null) {
    //   setState(() {
    //     _themeMode = ThemeMode.values.firstWhere(
    //       (e) => e.toString() == themeModeString,
    //       orElse: () => ThemeMode.system,
    //     );
    //   });
    // }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BookSummary',
      debugShowCheckedModeBanner: false,

      // Theme configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,

      // Initial route
      initialRoute: '/login',

      // Route generation
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/login':
            return MaterialPageRoute(
              builder: (_) => const LoginScreen(),
            );

          case '/signup':
            return MaterialPageRoute(
              builder: (_) => const SignUpScreen(),
            );

          case '/home':
            return MaterialPageRoute(
              builder: (_) => const BooksListScreen(),
            );

          case '/book-details':
            final book = settings.arguments as Book?;
            if (book == null) {
              return MaterialPageRoute(
                builder: (_) => const Scaffold(
                  body: Center(child: Text('Book not found')),
                ),
              );
            }
            return MaterialPageRoute(
              builder: (_) => BookDetailsScreen(book: book),
            );

          case '/history':
            return MaterialPageRoute(
              builder: (_) => const HistoryScreen(),
            );

          case '/subscription':
            return MaterialPageRoute(
              builder: (_) => const SubscriptionScreen(),
            );

          case '/settings':
            return MaterialPageRoute(
              builder: (_) => SettingsScreen(
                onThemeToggle: _toggleTheme,
                currentThemeMode: _themeMode,
              ),
            );

          default:
            return MaterialPageRoute(
              builder: (_) => const Scaffold(
                body: Center(child: Text('Page not found')),
              ),
            );
        }
      },
    );
  }
}

// Settings Screen
class SettingsScreen extends StatelessWidget {
  final VoidCallback onThemeToggle;
  final ThemeMode currentThemeMode;

  const SettingsScreen({
    super.key,
    required this.onThemeToggle,
    required this.currentThemeMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Theme Setting
          ListTile(
            leading: Icon(
              currentThemeMode == ThemeMode.dark
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
            title: const Text('Theme'),
            subtitle: Text(
              currentThemeMode == ThemeMode.light
                  ? 'Light Mode'
                  : currentThemeMode == ThemeMode.dark
                      ? 'Dark Mode'
                      : 'System',
            ),
            trailing: Switch(
              value: currentThemeMode == ThemeMode.dark,
              onChanged: (_) => onThemeToggle(),
            ),
          ),
          const Divider(),

          // Account Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Account',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Navigate to profile
            },
          ),
          ListTile(
            leading: const Icon(Icons.workspace_premium),
            title: const Text('Subscription'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.pushNamed(context, '/subscription');
            },
          ),
          const Divider(),

          // App Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'About',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'BookSummary',
                applicationVersion: '1.0.0',
                applicationIcon: const Icon(Icons.book_rounded, size: 48),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip),
            title: const Text('Privacy Policy'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Open privacy policy
            },
          ),
          ListTile(
            leading: const Icon(Icons.description),
            title: const Text('Terms of Service'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Open terms of service
            },
          ),
          const Divider(),

          // Logout
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // TODO: Implement logout
                        // FirebaseAuthService().signOut();
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/login',
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
