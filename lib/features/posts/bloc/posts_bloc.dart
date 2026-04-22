import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/api/api_service.dart';
import 'posts_event.dart';
import 'posts_state.dart';

///  PRESENTATION LOGIC LAYER
/// Depends ONLY on abstraction (ApiService)

class PostsBloc extends Bloc<PostsEvent, PostsState> {

  final ApiService api;

  PostsBloc(this.api) : super(PostsInitial()) {
    on<FetchPosts>(_onFetchPosts);
  }

  Future<void> _onFetchPosts(
      FetchPosts event,
      Emitter<PostsState> emit,
      ) async {

    emit(PostsLoading());

    try {
      final data = await api.fetchPosts();
      emit(PostsSuccess(data));
    } catch (e) {
      emit(PostsError("Failed to load posts"));
    }
  }
}