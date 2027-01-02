import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:janari/utils/result.dart';

enum SampleStatus { initial, loading, success, failure }

/// Shows the pattern every cubit follows. It is never shipped in the app.
class SampleCubit extends Cubit<SampleStatus> {
  SampleCubit(this._load) : super(SampleStatus.initial);

  final Future<Result<int>> Function() _load;

  Future<void> load() async {
    // Ignores a second tap while the first is still running.
    if (state == SampleStatus.loading) return;
    emit(SampleStatus.loading);
    final result = await _load();
    if (isClosed) return;
    switch (result) {
      case Ok():
        emit(SampleStatus.success);
      case Error():
        emit(SampleStatus.failure);
    }
  }
}
