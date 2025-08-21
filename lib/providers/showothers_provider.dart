//Async provider  to load  sharedpref from storage
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final showOthersNotifierProvider =
    StateNotifierProvider<ShowOthersNotifier, bool>((ref) {
      return ShowOthersNotifier();
    });

class ShowOthersNotifier extends StateNotifier<bool> {
  ShowOthersNotifier() : super(false) {
    load();
  }

  Future load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool('showOthersTab') ?? false;
  }

  void toggle(bool showOtherTabs) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('showOthersTa', showOtherTabs);
    state = showOtherTabs;
  }
}
