import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/posts/bloc/posts_page.dart';
import 'features/posts/bloc/posts_bloc.dart';
import 'core/api/api_service_impl.dart';
import 'features/timer/timer_page.dart';
import 'features/timer/cubit/timer_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => PostsBloc(ApiServiceImpl()),
          ),
          BlocProvider(
            create: (_) => TimerCubit(),
          ),
        ],
        child: Scaffold(
          body: Column(
            children: [
              const Expanded(child: PostsPage()),
              TimerPage(),
            ],
          ),
        ),
      ),
    );
  }
}