import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:musicapp/Config/Theme/app_theme.dart';
import 'package:musicapp/Config/Theme/theme_provider.dart';
import 'package:musicapp/Screen/Home/home_screen.dart';
import 'package:musicapp/Screen/Login/login_screen.dart';
import 'package:musicapp/Screen/Main/main_screen.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
      debugShowCheckedModeBanner: false,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      home: const MainScreen(),
    );
  }
}
