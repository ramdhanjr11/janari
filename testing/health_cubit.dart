import 'package:flutter_bloc/flutter_bloc.dart';

/// Holds made-up sensitive values, to prove that they never reach the log.
class HealthCubit extends Cubit<String> {
  HealthCubit() : super('secret-initial');

  void save() => emit('secret-reason');

  void fail() => addError(Exception('secret-error'), StackTrace.current);
}
