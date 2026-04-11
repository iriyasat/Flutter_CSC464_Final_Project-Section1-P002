import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'providers/game_provider.dart';
import 'providers/history_provider.dart';
import 'screens/game_screen.dart';
import 'screens/history_screen.dart';
import 'screens/setup_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RadiantToeApp());
}

class RadiantToeApp extends StatelessWidget {
  const RadiantToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<FirebaseApp>(
      future: Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      ),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              body: Center(
                child: Text(
                  'Firebase init failed: ${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }

        if (snapshot.connectionState != ConnectionState.done) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              body: Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFFF9800),
                ),
              ),
            ),
          );
        }

        return MultiProvider(
          providers: [
            ChangeNotifierProvider<GameProvider>(
              create: (_) => GameProvider(),
            ),
            ChangeNotifierProvider<HistoryProvider>(
              create: (_) => HistoryProvider()..init(),
            ),
          ],
          child: MaterialApp(
            title: 'Radiant Toe',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            initialRoute: '/setup',
            routes: {
              '/setup': (_) => const SetupScreen(),
              '/game': (_) => const GameScreen(),
              '/history': (_) => const HistoryScreen(),
            },
          ),
        );
      },
    );
  }
}
