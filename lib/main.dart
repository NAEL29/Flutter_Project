import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'Screens/home.page.dart';
import 'Screens/login.page.dart';
import 'Screens/register.page.dart';
import 'services/auth_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // Firebase n'est pas configure (ou la config est invalide) :
    // on affiche l'erreur au lieu d'un ecran blanc.
    runApp(FirebaseErrorApp(error: e));
    return;
  }
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  StreamSubscription<User?>? _authSub;

  @override
  void initState() {
    super.initState();
    // Si la session se termine (deconnexion, compte supprime, token expire),
    // on renvoie l'utilisateur vers le login, quel que soit l'ecran ouvert.
    var wasLoggedIn = AuthService.instance.currentUser != null;
    _authSub = AuthService.instance.authStateChanges().listen((user) {
      final isLoggedIn = user != null;
      if (wasLoggedIn && !isLoggedIn) {
        _navigatorKey.currentState?.pushNamedAndRemoveUntil(
          '/login',
          (route) => false,
        );
      }
      wasLoggedIn = isLoggedIn;
    });
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Gestion de la session : Firebase garde l'utilisateur connecte sur
    // l'appareil, donc au redemarrage on va directement au home.
    final loggedIn = AuthService.instance.currentUser != null;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: _navigatorKey,
      initialRoute: loggedIn ? '/home' : '/login',
      // Une seule page au demarrage (sinon le web empile "/" puis "/login"
      // et affiche une fleche retour inutile).
      onGenerateInitialRoutes: (initialRoute) {
        final isLoggedIn = AuthService.instance.currentUser != null;
        final name = initialRoute == '/register'
            ? '/register'
            : (isLoggedIn ? '/home' : '/login');
        return [
          MaterialPageRoute(
            builder: (_) => name == '/home'
                ? const HomePage()
                : name == '/register'
                    ? const RegisterPage()
                    : const LoginPage(),
            settings: RouteSettings(name: name),
          ),
        ];
      },
      onGenerateRoute: (settings) {
        final isLoggedIn = AuthService.instance.currentUser != null;
        Widget page;
        switch (settings.name) {
          case '/register':
            page = const RegisterPage();
          case '/home':
            // Route protegee : pas de home sans utilisateur connecte.
            page = isLoggedIn ? const HomePage() : const LoginPage();
          case '/login':
          default:
            page = const LoginPage();
        }
        return MaterialPageRoute(builder: (_) => page, settings: settings);
      },
    );
  }
}

/// Shown when Firebase could not start, e.g. before `flutterfire configure`.
class FirebaseErrorApp extends StatelessWidget {
  const FirebaseErrorApp({super.key, required this.error});
  final Object error;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 64),
                const SizedBox(height: 16),
                const Text(
                  'Firebase could not be initialized',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text('$error', textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
