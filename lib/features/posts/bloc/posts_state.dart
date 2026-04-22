abstract class PostsState {}

class PostsInitial extends PostsState {}

class PostsLoading extends PostsState {}

class PostsSuccess extends PostsState {
  final List<String> posts;
  PostsSuccess(this.posts);
}

class PostsError extends PostsState {
  final String message;
  PostsError(this.message);
}