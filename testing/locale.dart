import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

/// Runs the widget tests of a file as if the phone used [locale].
void useLocale(Locale locale) {
  final dispatcher =
      TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher;
  dispatcher.localesTestValue = [locale];
  addTearDown(dispatcher.clearLocalesTestValue);
}

void useIndonesian() => useLocale(const Locale('id'));
