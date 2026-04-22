import 'package:clean_flutter_app/features/timer/cubit/timer_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';


void main() {

  group('TimerCubit', () {

    ///  UNIT TEST: initial state
    test('initial state is correct', () {
      final cubit = TimerCubit();

      expect(cubit.state.seconds, 0);
      expect(cubit.state.running, false);
    });

    ///  UNIT TEST: start()
    blocTest<TimerCubit, TimerState>(
      'emits running = true when start is called',

      build: () => TimerCubit(),

      act: (cubit) => cubit.start(),

      expect: () => [
        isA<TimerState>().having((s) => s.running, 'running', true),
      ],
    );

    ///  UNIT TEST: stop()
    blocTest<TimerCubit, TimerState>(
      'emits running = false when stop is called',

      build: () => TimerCubit(),

      act: (cubit) {
        cubit.start();
        cubit.stop();
      },

      expect: () => [
        isA<TimerState>().having((s) => s.running, 'running', true),
        isA<TimerState>().having((s) => s.running, 'running', false),
      ],
    );

    ///  UNIT TEST: reset()
    blocTest<TimerCubit, TimerState>(
      'resets timer to 0',

      build: () => TimerCubit(),

      act: (cubit) {
        cubit.start();
        cubit.reset();
      },

      expect: () => [
        isA<TimerState>(),
        isA<TimerState>().having((s) => s.seconds, 'seconds', 0),
      ],
    );
  });
}