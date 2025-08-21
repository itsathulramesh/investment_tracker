import 'package:flutter/material.dart';
import 'package:investment_tracker/constants/colors.dart';

class StockIndicator extends StatelessWidget {
  const StockIndicator({super.key});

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
            _buildIndicator("NIFTY", 18500.50, 0.45),
            _buildIndicator("SENSEX", 61850.30, -0.32),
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
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: BankingColors.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "₹ ${value.toStringAsFixed(2)}",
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
              color: isPositive ? Colors.greenAccent : Colors.redAccent,
              size: 18,
            ),
            const SizedBox(width: 4),
            Text(
              "${changePercent.abs().toStringAsFixed(2)}%",
              style: TextStyle(
                fontSize: 14,
                color: isPositive ? Colors.greenAccent : Colors.redAccent,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
