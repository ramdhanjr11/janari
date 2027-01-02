import 'package:flutter_bloc/flutter_bloc.dart';

/// Receives made-up sensitive events, to prove that they never reach the log.
class HealthBloc extends Bloc<Object, String> {
  HealthBloc() : super('secret-initial') {
    on<Object>((event, emit) => emit('secret-reason'));
  }
}
