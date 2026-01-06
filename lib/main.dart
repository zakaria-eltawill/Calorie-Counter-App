import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'package:zakaria_final_exam/l10n/app_localizations.dart';
import 'repositories/auth_repository.dart';
import 'repositories/food_entry_repository.dart';
import 'screens/auth/auth_gate.dart';
import 'state/auth_provider.dart';
import 'state/food_entries_provider.dart';
import 'state/preferences_provider.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const CalorieCounterApp());
}

class CalorieCounterApp extends StatelessWidget {
  const CalorieCounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepository = AuthRepository(fb.FirebaseAuth.instance);
    final foodRepository = FoodEntryRepository(FirebaseFirestore.instance);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PreferencesProvider()),
        ChangeNotifierProvider(
          create: (_) => AuthProvider(repository: authRepository),
        ),
        // Food entries provider depends on the authenticated user.
        ChangeNotifierProxyProvider<AuthProvider, FoodEntriesProvider?>(
          create: (_) => null,
          update: (_, auth, previous) {
            final userId = auth.userId;
            if (userId == null) return null;
            // Re-create provider when user changes.
            return FoodEntriesProvider(
              repository: foodRepository,
              userId: userId,
            );
          },
        ),
      ],
      child: Consumer<PreferencesProvider>(
        builder: (context, prefs, _) {
          // Ensure locale is Arabic by default
          final currentLocale = prefs.locale;
          // Debug: Print locale to verify
          debugPrint('Current locale: ${currentLocale.languageCode}');
          
          return MaterialApp(
            title: 'Calorie Counter', // App title (not shown in UI)
            theme: AppTheme.light(currentLocale),
            darkTheme: AppTheme.dark(currentLocale),
            themeMode: prefs.themeMode,
            locale: currentLocale, // Force use of preference locale
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            debugShowCheckedModeBanner: false,
            home: const AuthGate(),
          );
        },
      ),
    );
  }
}
