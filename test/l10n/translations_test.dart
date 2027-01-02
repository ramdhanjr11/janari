import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  Map<String, String> read(String language) {
    final file = File('lib/l10n/app_$language.arb');
    final content = jsonDecode(file.readAsStringSync()) as Map<String, Object?>;
    return {
      for (final MapEntry(:key, :value) in content.entries)
        if (!key.startsWith('@')) key: value! as String,
    };
  }

  test('every text exists in both languages', () {
    final indonesian = read('id');
    final english = read('en');

    expect(english.keys.toSet(), indonesian.keys.toSet());
    for (final texts in [indonesian, english]) {
      final empty = texts.entries.where((text) => text.value.trim().isEmpty);
      expect(empty.map((text) => text.key), isEmpty);
    }
  });

  test('screens do not contain text of their own', () {
    final literal = RegExp(
      r'''(Text\(\s*|(label|title|tooltip|hintText|labelText|semanticLabel):\s*)'[^'$]*[A-Za-z]{2}''',
    );
    final files = Directory('lib/ui')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));

    for (final file in files) {
      expect(
        literal.hasMatch(file.readAsStringSync()),
        isFalse,
        reason: '${file.path} has text that is not in l10n',
      );
    }
  });
}
