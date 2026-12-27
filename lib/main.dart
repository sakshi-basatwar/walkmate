import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/providers/mission_provider.dart';
import 'package:walkmate/providers/user_provider.dart';
import 'package:walkmate/screens/splash.dart';

void main() {
  runApp(
    // UserProvider must be above MissionProvider because MissionProvider
    // depends on it.
    ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: ChangeNotifierProxyProvider<UserProvider, MissionProvider>(
        create: (ctx) =>
            MissionProvider(userProvider: ctx.read<UserProvider>()),
        update: (_, user, prev) =>
            prev ?? MissionProvider(userProvider: user),
        child: const WalkMateApp(),
      ),
    ),
  );
}

class WalkMateApp extends StatelessWidget {
  const WalkMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WalkMate',
      theme: _buildTheme(),
      home: const SplashScreen(),
    );
  }

  ThemeData _buildTheme() {
    const base = AppColor.navy;
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColor.primary,
        primary: AppColor.primary,
        onPrimary: Colors.white,
        surface: AppColor.card,
        onSurface: base,
        // ignore: deprecated_member_use
        background: AppColor.background,
      ),
      scaffoldBackgroundColor: AppColor.background,
      cardTheme: CardThemeData(
        color: AppColor.card,
        elevation: 0,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: EdgeInsets.zero,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColor.card,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: base),
        titleTextStyle: TextStyle(
          color: base,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColor.card,
        hintStyle: const TextStyle(color: AppColor.muted),
        labelStyle: const TextStyle(color: AppColor.muted),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColor.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColor.accent, width: 1.5),
        ),
      ),
      textTheme: const TextTheme(
        displaySmall: TextStyle(
            fontSize: 32, fontWeight: FontWeight.w800, color: base),
        headlineMedium: TextStyle(
            fontSize: 24, fontWeight: FontWeight.w700, color: base),
        headlineSmall: TextStyle(
            fontSize: 20, fontWeight: FontWeight.w700, color: base),
        titleLarge: TextStyle(
            fontSize: 18, fontWeight: FontWeight.w700, color: base),
        titleMedium: TextStyle(
            fontSize: 16, fontWeight: FontWeight.w600, color: base),
        bodyLarge: TextStyle(fontSize: 16, color: base),
        bodyMedium: TextStyle(fontSize: 14, color: AppColor.muted),
        labelLarge: TextStyle(
            fontSize: 14, fontWeight: FontWeight.w600, color: base),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColor.card,
        selectedItemColor: AppColor.primary,
        unselectedItemColor: AppColor.muted,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        selectedLabelStyle:
            TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        unselectedLabelStyle: TextStyle(fontSize: 11),
      ),
    );
  }
}
