import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:investment_tracker/providers/navigaton_provider.dart';
import 'package:investment_tracker/screens/home/tabs/home_tab.dart';
import 'package:investment_tracker/screens/home/tabs/investments_tab.dart';
import 'package:investment_tracker/screens/home/tabs/reports_tab.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(bottonNavigationProvider);
    return SafeArea(
      child: Scaffold(
        body: IndexedStack(
          index: currentIndex,
          children: [InvestmentsTab(), HomeTab(), ReportsTab()],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) =>
              ref.read(bottonNavigationProvider.notifier).state = index,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.pie_chart),
              label: "Investments",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
              icon: Icon(Icons.analytics),
              label: "Reports",
            ),
          ],
        ),
      ),
    );
  }
}
