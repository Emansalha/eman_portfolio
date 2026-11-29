import 'package:flutter/material.dart';

import 'content.dart';

/// The site is English-only. The Arabic texts in content.dart are kept
/// but never shown; set [isAr] to true here to bring Arabic back.
class LangController extends ChangeNotifier {
  final bool isAr = false;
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
