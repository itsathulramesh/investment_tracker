import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:investment_tracker/constants/colors.dart';
import 'package:investment_tracker/providers/bottombar_navigation_provider.dart';
import 'package:investment_tracker/screens/home/tabs/home.dart';
import 'package:investment_tracker/screens/home/tabs/investments.dart';
import 'package:investment_tracker/screens/home/tabs/reports.dart';
import 'package:investment_tracker/screens/home/tabs/settings.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(bottonNavigationProvider);
    final pages = [Investments(), Home(), Reports(), Settings()];
    final navItems = const [
      Icon(Icons.trending_up, size: 28, color: Colors.white), // Investments
      Icon(Icons.home, size: 28, color: Colors.white), // Home
      Icon(Icons.article, size: 28, color: Colors.white), //reports
      Icon(Icons.settings, size: 28, color: Colors.white), // Settings
    ];

    return SafeArea(
      child: Scaffold(
        body: IndexedStack(index: currentIndex, children: pages),
        bottomNavigationBar: CurvedNavigationBar(
          index: 1,
          backgroundColor: BankingColors.background, // matches screen bg
          color: BankingColors.primaryBlue, // main nav bar color
          buttonBackgroundColor: BankingColors.accentBlue, // circle highlight
          animationDuration: const Duration(milliseconds: 300),
          height: 60,
          items: navItems,
          onTap: (index) {
            ref.read(bottonNavigationProvider.notifier).state = index;
          },
        ),
      ),
    );
  }
}
