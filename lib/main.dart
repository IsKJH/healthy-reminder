import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:healthy_reminder/features/home/screens/home_screen.dart';
import 'package:healthy_reminder/features/home/screens/router_test_screen.dart';
import 'package:healthy_reminder/features/home/screens/signup_screen.dart';
import 'package:healthy_reminder/shared/widgets/main_shell.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

final GoRouter _router = GoRouter(
  redirect: (context, state) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? nickname = prefs.getString("nickname");

    if (nickname == null && state.matchedLocation != "/signup") {
      return "/signup";
    }

    return null;
  },
  routes: <RouteBase>[
    GoRoute(
      path: "/signup",
      builder: (BuildContext context, GoRouterState state) {
        return const SignupScreen();
      },
    ),
    ShellRoute(
      builder: (context, state, child) {
        return MainShell(child: child);
      },
      routes: [
        GoRoute(
          path: "/",
          builder: (BuildContext context, GoRouterState state) {
            return const HomeScreen();
          },
        ),
        GoRoute(
          path: "/router-test",
          builder: (BuildContext context, GoRouterState state) {
            return const RouterTestScreen();
          },
        ),
      ],
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'healthy_reminder',
      theme: ThemeData(fontFamily: GoogleFonts.jua().fontFamily),
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
