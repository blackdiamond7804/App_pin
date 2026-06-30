import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'viewmodel/contacto_viewmodel.dart';
import 'viewmodel/theme_viewmodel.dart';
import 'core/theme/app_theme.dart';
import 'view/pin_page.dart';
import 'viewmodel/language_viewmodel.dart';
import 'viewmodel/pin_viewmodel.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PinViewModel(),
        ),

        ChangeNotifierProvider(
          create: (_) => ContactoViewModel(),
        ),

        ChangeNotifierProvider(
          create: (_) => ThemeViewModel(),
        ),

        ChangeNotifierProvider(
          create: (_) => LanguageViewModel(),
        ),
      ],
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    final themeProvider = context.watch<ThemeViewModel>();
    final languageProvider = context.watch<LanguageViewModel>();
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
      locale: languageProvider.locale,
      home: const PinPage(),
    );
  }
}