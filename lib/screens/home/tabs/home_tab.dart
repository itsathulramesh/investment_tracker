import 'package:flutter/material.dart';
import 'package:investment_tracker/widgets/highlight_card.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          HighlightCard(),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (ctx, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text("Recent Activity #$index"),
                    subtitle: const Text("Details about this activity..."),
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
