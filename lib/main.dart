import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:investment_tracker/constants/colors.dart';
import 'package:investment_tracker/screens/splash/splash_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      title: 'Investment Tracker',
      // theme: ThemeData(
      //   brightness: Brightness.dark,
      //   scaffoldBackgroundColor: BankingColors.background,
      //   cardColor: BankingColors.card,

      //   appBarTheme: const AppBarTheme(
      //     backgroundColor: BankingColors.background,
      //     elevation: 0,
      //     titleTextStyle: TextStyle(
      //       color: BankingColors.textPrimary,
      //       fontSize: 20,
      //       fontWeight: FontWeight.bold,
      //     ),
      //     iconTheme: IconThemeData(color: BankingColors.textPrimary),
      //   ),

      //   textTheme: const TextTheme(
      //     bodyLarge: TextStyle(color: BankingColors.textPrimary),
      //     bodyMedium: TextStyle(color: BankingColors.textSecondary),
      //   ),

      //   elevatedButtonTheme: ElevatedButtonThemeData(
      //     style: ElevatedButton.styleFrom(
      //       backgroundColor: BankingColors.accentBlue, // trust color
      //       foregroundColor: BankingColors.textPrimary,
      //       shape: const RoundedRectangleBorder(
      //         borderRadius: BorderRadius.all(Radius.circular(12)),
      //       ),
      //     ),
      //   ),

      //   floatingActionButtonTheme: const FloatingActionButtonThemeData(
      //     backgroundColor: BankingColors.accentTeal, // secondary accent
      //     foregroundColor: BankingColors.textPrimary,
      //   ),

      //   iconTheme: const IconThemeData(color: BankingColors.accentBlue),
      // ),
      home: const SplashScreen(),
    );
  }
}
