import 'package:flutter/material.dart';
import 'package:investment_tracker/constants/colors.dart';

class InvestmentListCard extends StatelessWidget {
  final String name;
  final String type;
  final double amount;

  const InvestmentListCard({
    super.key,
    required this.name,
    required this.type,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: BankingColors.card,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Mini icon or graph placeholder
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: BankingColors.accentTeal.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  type == "Stock"
                      ? Icons.show_chart
                      : type == "Mutual Fund"
                      ? Icons.pie_chart
                      : Icons.circle,
                  color: BankingColors.accentTeal,
                  size: 24,
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Investment info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    type,
                    style: TextStyle(
                      fontSize: 14,
                      color: BankingColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            // Amount
            Text(
              "₹ ${amount.toStringAsFixed(0)}",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: BankingColors.accentBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
