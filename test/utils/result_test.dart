import 'package:flutter_test/flutter_test.dart';
import 'package:janari/utils/result.dart';

void main() {
  final exception = Exception('disk full');

  String describe(Result<int> result) => switch (result) {
    Ok(:final value) => 'ok $value',
    Error(:final error) => 'error $error',
  };

  test('holds the value when the operation succeeds', () {
    expect(describe(const Result.ok(3)), 'ok 3');
  });

  test('holds the exception when the operation fails', () {
    expect(describe(Result.error(exception)), 'error $exception');
  });

  test('compares by content', () {
    expect(const Result.ok(3), const Result.ok(3));
    expect(const Result.ok(3), isNot(const Result.ok(4)));
    expect(Result<int>.error(exception), Result<int>.error(exception));
    expect(Result<int>.error(exception), isNot(const Result.ok(3)));
  });
}
