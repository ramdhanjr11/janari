import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Guards the platform files that no Dart code would notice changing.
void main() {
  test('Android blocks traffic without encryption', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    final network = File(
      'android/app/src/main/res/xml/network_security_config.xml',
    ).readAsStringSync();

    expect(manifest, contains('android:usesCleartextTraffic="false"'));
    expect(manifest, contains('@xml/network_security_config'));
    expect(network, contains('cleartextTrafficPermitted="false"'));
    expect(network, isNot(contains('cleartextTrafficPermitted="true"')));
  });

  test('iOS blocks traffic without encryption', () {
    final plist = File('ios/Runner/Info.plist').readAsStringSync();

    expect(plist, matches(RegExp(r'NSAllowsArbitraryLoads</key>\s*<false/>')));
    expect(plist, isNot(contains('NSExceptionDomains')));
  });
}
