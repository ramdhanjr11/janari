import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:janari/utils/app_bloc_observer.dart';
import 'package:logging/logging.dart';

import '../../testing/health_bloc.dart';
import '../../testing/health_cubit.dart';

void main() {
  test('logs type names only, never states, events, or errors', () async {
    final previousObserver = Bloc.observer;
    final previousLevel = Logger.root.level;
    addTearDown(() {
      Bloc.observer = previousObserver;
      Logger.root.level = previousLevel;
    });
    final records = <LogRecord>[];
    Bloc.observer = const AppBlocObserver();
    Logger.root.level = Level.ALL;
    final subscription = Logger.root.onRecord.listen(records.add);
    addTearDown(subscription.cancel);

    final cubit = HealthCubit()
      ..save()
      ..fail();
    final bloc = HealthBloc()..add('secret-event');
    await Future<void>.delayed(Duration.zero);
    await cubit.close();
    await bloc.close();

    final log = records.map((r) => '${r.message} ${r.error}').join('\n');
    expect(log, contains('HealthCubit changed'));
    expect(log, contains('HealthBloc received String'));
    expect(log, contains('HealthCubit failed with'));
    expect(log, isNot(contains('secret')));
  });
}
