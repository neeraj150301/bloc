import 'package:blocc/bloc/post_bloc/post_event.dart';
import 'package:blocc/bloc/post_bloc/post_state.dart';
import 'package:blocc/repository/post_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostBloc extends Bloc<PostEvent, PostState> {

  PostRepo postRepo = PostRepo();

  PostBloc(PostRepo postRepo): super(const PostState()) {
    on<FetchPostsEvent>(_onFetchPosts);
    on<SearchPostsEvent>(_onSearchPosts);
  }

  Future<void> _onFetchPosts(FetchPostsEvent event, Emitter<PostState> emit) async {
    emit(state.copyWith(status: PostStatus.loading));
    try {
      final posts = await PostRepo().getPosts();
      emit(state.copyWith(status: PostStatus.loaded, posts: posts));
    } catch (e) {
      emit(state.copyWith(status: PostStatus.error, errorMessage: e.toString()));
    }
  }
  
  void _onSearchPosts(SearchPostsEvent event, Emitter<PostState> emit) {
    
    final filteredPosts = state.posts.where((post) { return post.title!.contains(event.searchText);
    }).toList();
    if(event.searchText.isNotEmpty && filteredPosts.isEmpty){
      emit(state.copyWith(errorMessage: "No post found"));
    }else{
      emit(state.copyWith(errorMessage: ""));

    }
    emit(state.copyWith(filteredPosts: filteredPosts));
  }
}