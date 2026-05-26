import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:party_bomb/pages/settings_page.dart';
import 'package:party_bomb/providers/flag_button_color_provider.dart';
import 'package:party_bomb/providers/language_provider.dart';
import 'pages/bomb_page.dart';
import 'pages/splash_screen.dart';
import 'pages/info_page.dart';
import 'providers/score_counter_provider.dart';
import 'providers/round_count_provider.dart';
import 'package:party_bomb/shared_pref/shared_preferences.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserPreferences.init();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ScoreCounter()),
        ChangeNotifierProvider(create: (_) => RoundCounter()),
        ChangeNotifierProvider(create: (_) => SetLanguage()),
        ChangeNotifierProvider(create: (_) => GetFlagButtonColor()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
    } else {
      try {
      } catch (e) {
        print(e);
      }
    }
    return MaterialApp(
      theme: ThemeData(
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: <TargetPlatform, PageTransitionsBuilder>{
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
            //web gets no animation
          },
        ),
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Colors.grey),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MySplashScreen(),
        '/bomb': (context) => const BombPage(),
        '/settings': (context) => const SettingsPage(),
        '/info': (context) => const InfoPage(),
      },
    );
  }
}
