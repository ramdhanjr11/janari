import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:janari/utils/result.dart';

import '../../testing/sample_cubit.dart';

void main() {
  var calls = 0;
  setUp(() => calls = 0);

  blocTest<SampleCubit, SampleStatus>(
    'loads once when tapped twice',
    build: () => SampleCubit(() async {
      calls++;
      return const Result.ok(1);
    }),
    act: (cubit) => Future.wait([cubit.load(), cubit.load()]),
    expect: () => [SampleStatus.loading, SampleStatus.success],
    verify: (_) => expect(calls, 1),
  );

  blocTest<SampleCubit, SampleStatus>(
    'can load again after a failure',
    build: () => SampleCubit(() async {
      calls++;
      return calls == 1
          ? Result.error(Exception('offline'))
          : const Result.ok(1);
    }),
    act: (cubit) async {
      await cubit.load();
      await cubit.load();
    },
    expect: () => [
      SampleStatus.loading,
      SampleStatus.failure,
      SampleStatus.loading,
      SampleStatus.success,
    ],
  );

  test('does not emit after it is closed', () async {
    final pending = Completer<Result<int>>();
    final cubit = SampleCubit(() => pending.future);
    final load = cubit.load();
    await cubit.close();
    pending.complete(const Result.ok(1));

    await expectLater(load, completes);
  });
}
