import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:investment_tracker/providers/showothers_provider.dart';

class Settings extends ConsumerWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showOthers = ref.watch(showOthersNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Enable 'Others' Investments"),
            value: showOthers,
            onChanged: (value) {
              ref.read(showOthersNotifierProvider.notifier).toggle(value);
            },
          ),
        ],
      ),
    );
  }
}
