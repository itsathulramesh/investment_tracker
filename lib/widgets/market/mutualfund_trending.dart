import 'package:flutter/material.dart';
import 'package:investment_tracker/constants/colors.dart';

class MutualFundIndicator extends StatelessWidget {
  const MutualFundIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: BankingColors.card,
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Trending Mutual Funds",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: BankingColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildFund("Axis Bluechip", 18.2),
                _buildFund("SBI Small Cap", 24.5),
                _buildFund("HDFC Equity", 15.7),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFund(String name, double returnPercent) {
    final isPositive = returnPercent >= 0;
    return Column(
      children: [
        Text(
          name,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: BankingColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Icon(
              isPositive ? Icons.arrow_upward : Icons.arrow_downward,
              color: isPositive
                  ? BankingColors.profitGreen
                  : BankingColors.lossRed,
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(
              "${returnPercent.toStringAsFixed(1)}%",
              style: TextStyle(
                fontSize: 14,
                color: isPositive
                    ? BankingColors.profitGreen
                    : BankingColors.lossRed,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
