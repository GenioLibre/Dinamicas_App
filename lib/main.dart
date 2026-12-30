import 'package:flutter/material.dart';
import 'ads.dart';
import 'l10n/l10n.dart';
import 'models/covers.dart';
import 'models/saved_game.dart';
import 'pages/home_page.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SavedGame.init();
  await Covers.init();
  appLanguage.value = SavedGame.language;
  runApp(const MyApp());
  Ads.start();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: appLanguage,
      builder: (context, language, _) => MaterialApp(
        onGenerateTitle: (context) => context.l10n.appTitle,
        locale: language == null ? null : Locale(language),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: buildTheme(),
        home: const HomePage(),
      ),
    );
  }
}
