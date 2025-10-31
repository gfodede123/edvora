import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'features/auth/auth_page.dart';
import 'features/home/home_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;

    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (c, s) => const AuthPage()),
        GoRoute(path: '/home', builder: (c, s) => const HomePage()),
      ],
      redirect: (context, state) {
        final user = supabase.auth.currentUser;
       // final loggingIn = state.uri.path == '/';
        final loggingIn = state.matchedLocation == '/';
        if (user == null && !loggingIn) return '/';
        if (user != null && loggingIn) return '/home';
        return null;
      },
      refreshListenable: SupabaseAuthStateNotifier(),
    );

    return MaterialApp.router(
      title: 'Edvora',
      routerConfig: router,
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}

class SupabaseAuthStateNotifier extends ChangeNotifier {
  SupabaseAuthStateNotifier() {
    Supabase.instance.client.auth.onAuthStateChange.listen((event) {
      notifyListeners();
    });
  }
}
