import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/providers/book_provider.dart';
import 'package:myapp/screens/book_details_screen.dart';
import 'package:myapp/screens/home_screen.dart';
import 'package:myapp/screens/my_profile_screen.dart';
import 'package:myapp/screens/my_shelf_screen.dart';
import 'package:myapp/screens/settings_screen.dart';
import 'package:myapp/screens/signin_screen.dart';
import 'package:myapp/screens/signup_screen.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

  runApp(const AppInitializer());
}

class AppInitializer extends StatelessWidget {
  const AppInitializer({super.key});

  @override
  Widget build(BuildContext context) {
    final bookProvider = BookProvider();

    return FutureBuilder(
      future: bookProvider.init(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(
              backgroundColor: Color(0xFF001f1f),
              body: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return MaterialApp(
            home: Scaffold(
              backgroundColor: Color(0xFF001f1f),
              body: Center(
                child: Text('Error initializing app: ${snapshot.error}'),
              ),
            ),
          );
        }

        return ChangeNotifierProvider.value(
          value: bookProvider,
          child: const MyApp(),
        );
      },
    );
  }
}

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/signin',
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: '/my-shelf',
      builder: (context, state) => const MyShelfScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/my-profile',
      builder: (context, state) => const MyProfileScreen(),
    ),
    GoRoute(
        path: '/book-details',
        builder: (context, state) {
          final book = state.extra as dynamic;
          return BookDetailsScreen(book: book);
        }),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ReadSphere',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF002e2e),
        scaffoldBackgroundColor: const Color(0xFF001f1f),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF009688),
          secondary: Color(0xFF004d40),
        ),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}
