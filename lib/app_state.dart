import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'content.dart';

/// Holds the current language and remembers it between visits.
class LangController extends ChangeNotifier {
  bool isAr = false;

  Future<void> load() async {
    try {
      final p = await SharedPreferences.getInstance();
      isAr = p.getString('lang') == 'ar';
      notifyListeners();
    } catch (_) {}
  }

  Future<void> toggle() async {
    isAr = !isAr;
    notifyListeners();
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString('lang', isAr ? 'ar' : 'en');
    } catch (_) {}
  }
}

class Lang extends InheritedNotifier<LangController> {
  const Lang({super.key, required LangController controller, required super.child}) : super(notifier: controller);

  static LangController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<Lang>()!.notifier!;
}

extension LangX on BuildContext {
  bool get isAr => Lang.of(this).isAr;
  String tx(Tx t) => t.of(isAr);
}
