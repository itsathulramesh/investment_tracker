import 'package:flutter/material.dart';
import 'package:investment_tracker/widgets/highlight_card.dart';
import 'package:investment_tracker/constants/colors.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        children: [
          const HighlightCard(),
          SizedBox(height: 10), // already styled with blue theme
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (ctx, index) {
                return Card(
                  color: BankingColors.card, // dark card background
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    title: Text(
                      "Recent Activity #$index",
                      style: const TextStyle(
                        color: BankingColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: const Text(
                      "Details about this activity...",
                      style: TextStyle(color: BankingColors.textSecondary),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: BankingColors.accentBlue,
                      size: 18,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
