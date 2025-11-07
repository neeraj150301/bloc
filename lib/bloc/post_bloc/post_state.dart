import 'package:blocc/model/post_model.dart';
import 'package:equatable/equatable.dart';

enum PostStatus { loading, loaded, error }

class PostState extends Equatable {
  final PostStatus status;
  final List<PostModel> posts;
  final List<PostModel> filteredPosts;
  final String errorMessage;

  const PostState({
    this.status = PostStatus.loading,
    this.posts = const [],
    this.filteredPosts = const [],
    this.errorMessage = '',
  });

  PostState copyWith({
    PostStatus? status,
    List<PostModel>? posts,
    List<PostModel>? filteredPosts,
    String? errorMessage,
  }) {
    return PostState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      filteredPosts: filteredPosts ?? this.filteredPosts,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, posts, errorMessage, filteredPosts];
  
}