import 'package:clean_flutter_app/features/posts/bloc/posts_bloc.dart';
import 'package:clean_flutter_app/features/posts/bloc/posts_event.dart';
import 'package:clean_flutter_app/features/posts/bloc/posts_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';


import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';

import '../unit/api_service_test.dart';


void main() {

  group('PostsBloc', () {

    blocTest<PostsBloc, PostsState>(
      'emits Loading → Success',

      build: () => PostsBloc(FakeApiService()),

      act: (bloc) => bloc.add(FetchPosts()),

      expect: () => [
        PostsLoading(),
        isA<PostsSuccess>(),
      ],
    );

    blocTest<PostsBloc, PostsState>(
      'returns correct data',

      build: () => PostsBloc(FakeApiService()),

      act: (bloc) => bloc.add(FetchPosts()),

      verify: (bloc) {
        final state = bloc.state;

        if (state is PostsSuccess) {
          expect(state.posts, ["Post A", "Post B"]);
        }
      },
    );
  });
}
