import 'package:flutter/material.dart';
import 'package:investment_tracker/constants/colors.dart';

class CryptoIndicator extends StatelessWidget {
  const CryptoIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: BankingColors.card,
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildIndicator("BTC", 29500.75, 2.15),
            _buildIndicator("ETH", 1850.20, -1.25),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicator(String name, double value, double changePercent) {
    final isPositive = changePercent >= 0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: BankingColors.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "\$ ${value.toStringAsFixed(2)}",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(
              isPositive ? Icons.arrow_upward : Icons.arrow_downward,
              color: isPositive ? BankingColors.profitGreen : BankingColors.lossRed,
              size: 18,
            ),
            const SizedBox(width: 4),
            Text(
              "${changePercent.abs().toStringAsFixed(2)}%",
              style: TextStyle(
                fontSize: 14,
                color: isPositive ? BankingColors.profitGreen : BankingColors.lossRed,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
