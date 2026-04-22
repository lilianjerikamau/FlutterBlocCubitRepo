import 'package:clean_flutter_app/features/timer/cubit/timer_cubit.dart';
import 'package:clean_flutter_app/features/timer/timer_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


void main() {

  testWidgets('TimerPage renders correctly', (tester) async {

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => TimerCubit(),
          child: TimerPage(),
        ),
      ),
    );

    /// 🧠 UI ASSERTION
    expect(find.text("Timer: 0"), findsOneWidget);
  });

  testWidgets('Start button exists', (tester) async {

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => TimerCubit(),
          child: TimerPage(),
        ),
      ),
    );

    expect(find.text("Start"), findsOneWidget);
  });

  testWidgets('Stop button works in UI', (tester) async {

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => TimerCubit(),
          child: TimerPage(),
        ),
      ),
    );

    await tester.tap(find.text("Stop"));
    await tester.pump();

    expect(find.text("Stop"), findsOneWidget);
  });
}