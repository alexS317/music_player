import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_player/screens/home.dart';
import 'package:music_player/widgets/player_overlay.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    const seedColor = Color.fromARGB(255, 63, 73, 224);

    ThemeData buildTheme(Brightness brightness) {
      final colorScheme = ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: brightness,
      );
      return ThemeData(
        colorScheme: colorScheme,
        appBarTheme: AppBarThemeData(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
        ),
        listTileTheme: ListTileThemeData(iconColor: colorScheme.primary),
        useMaterial3: true,
      );
    }

    return ProviderScope(
      child: MaterialApp(
        title: 'Music Player',
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: ThemeMode.system,
        builder: (context, child) => SafeArea(
          child: Stack(children: [child ?? SizedBox.shrink(), PlayerOverlay()]),
        ),
        home: HomeScreen(),
      ),
    );
  }
}
