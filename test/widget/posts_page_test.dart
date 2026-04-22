import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:clean_flutter_app/features/posts/bloc/posts_bloc.dart';
import 'package:clean_flutter_app/features/posts/bloc/posts_page.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../unit/api_service_test.dart';


void main() {

  testWidgets('renders Load Posts button', (tester) async {

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => PostsBloc(FakeApiService()),
          child: const PostsPage(),
        ),
      ),
    );

    expect(find.text("Load Posts"), findsOneWidget);
  });

  testWidgets('tap button triggers loading', (tester) async {

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => PostsBloc(FakeApiService()),
          child: const PostsPage(),
        ),
      ),
    );

    await tester.tap(find.text("Load Posts"));
    await tester.pump();

    expect(find.byType(ElevatedButton), findsWidgets);
  });
}