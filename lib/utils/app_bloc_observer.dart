import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logging/logging.dart';

/// Logs which cubits and blocs change, and never what they hold.
///
/// States, events, and errors can carry health data, so only type names are
/// written.
class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  static final _log = Logger('Bloc');

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    _log.fine('${bloc.runtimeType} created');
  }

  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
    _log.fine('${bloc.runtimeType} received ${event.runtimeType}');
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    _log.fine('${bloc.runtimeType} changed');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    _log.severe('${bloc.runtimeType} failed with ${error.runtimeType}');
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    super.onClose(bloc);
    _log.fine('${bloc.runtimeType} closed');
  }
}
