import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:investment_tracker/utils/graph_loader.dart';
import 'package:investment_tracker/constants/colors.dart';
import 'package:investment_tracker/screens/home/home_screen.dart';
import 'package:investment_tracker/utils/screen_utils.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    navigate(context);
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image(
              width: ScreenUtils.width(context) * 0.6,
              image: AssetImage('assets/images/logo.png'),
            ),
          ),
          SizedBox(height: 40),
          Text(
            "Investment Tracker",
            style: TextStyle(
              fontSize: 26,
              color: BankingColors.textPrimary, // White text from theme
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(height: 20),
          GraphLoader(),
        ],
      ),
    );
  }

  Future navigate(ctx) async {
    await Future.delayed(const Duration(seconds: 4));
    Navigator.of(
      ctx,
    ).pushReplacement(MaterialPageRoute(builder: (ctx) => const HomeScreen()));
  }
}
