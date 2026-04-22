import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

class TimerState {
  final int seconds;
  final bool running;

  TimerState({required this.seconds, required this.running});

  TimerState copyWith({int? seconds, bool? running}) {
    return TimerState(
      seconds: seconds ?? this.seconds,
      running: running ?? this.running,
    );
  }
}

class TimerCubit extends Cubit<TimerState> {
  Timer? _timer;

  TimerCubit()
      : super(TimerState(seconds: 0, running: false));

  void start() {
    _timer?.cancel();

    emit(state.copyWith(running: true));

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      emit(state.copyWith(seconds: state.seconds + 1));
    });
  }

  void stop() {
    _timer?.cancel();
    emit(state.copyWith(running: false));
  }

  void reset() {
    _timer?.cancel();
    emit(TimerState(seconds: 0, running: false));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}