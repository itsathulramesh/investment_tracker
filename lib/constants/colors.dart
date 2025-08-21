import 'package:flutter/material.dart';

/// TRUST & STABILITY (Banking Style)
/// ------------------------------
class BankingColors {
  static const Color background = Color(0xFF121212); // Dark grey / near black
  static const Color card = Color(
    0xFF1E1E2C,
  ); // Slightly lighter dark for cards
  static const Color textPrimary = Colors.white; // Main text
  static const Color textSecondary = Colors.white70; // Subtle text

  // Gradient / Highlight Colors
  static const Color primaryBlue = Color(
    0xFF0D47A1,
  ); // Dark blue for gradient start
  static const Color accentBlue = Color(0xFF1976D2); // Medium blue / accent
  static const Color accentTeal = Color(
    0xFF26A69A,
  ); // Optional secondary accent

  // Optional: profit/loss colors
  static const Color profitGreen = Color(0xFF4CAF50);
  static const Color lossRed = Color(0xFFF44336);
}
