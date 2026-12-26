import 'package:flutter/material.dart';
import 'models/saved_game.dart';
import 'pages/home_page.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SavedGame.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dinámicas Cristianas',
      theme: buildTheme(),
      home: const HomePage(),
    );
  }
}
