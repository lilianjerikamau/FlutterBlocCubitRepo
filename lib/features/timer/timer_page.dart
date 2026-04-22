import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/timer_cubit.dart';


class TimerPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerCubit, TimerState>(
      builder: (context, state) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Timer: ${state.seconds}"),

            ElevatedButton(
              onPressed: () => context.read<TimerCubit>().start(),
              child: const Text("Start"),
            ),

            ElevatedButton(
              onPressed: () => context.read<TimerCubit>().stop(),
              child: const Text("Stop"),
            ),

            ElevatedButton(
              onPressed: () => context.read<TimerCubit>().reset(),
              child: const Text("Reset"),
            ),
          ],
        );
      },
    );
  }
}
// User taps start
// ↓
// startTimer() called
// ↓
// Cubit emits new state
// ↓
// UI updates