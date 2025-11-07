import 'package:blocc/bloc/post_bloc/post_bloc.dart';
import 'package:blocc/bloc/post_bloc/post_event.dart';
import 'package:blocc/bloc/post_bloc/post_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<PostBloc>().add(FetchPostsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post Screen')),
      body: BlocBuilder<PostBloc, PostState>(
        builder: (context, state) {
          if (state.status == PostStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == PostStatus.error) {
            return Center(child: Text('Error: ${state.errorMessage}'));
          } else {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10.0),
                        ),
                      ),
                      hint: Text("Search with title"),
                    ),
                    onChanged: (value) {
                      context.read<PostBloc>().add(SearchPostsEvent(searchText: value));
                    },
                  ),
                ),
                Expanded(
                  child: state.errorMessage.isNotEmpty ? Center(child: Text(state.errorMessage)) : ListView.builder(
                    itemCount: state.filteredPosts.isNotEmpty ? state.filteredPosts.length : state.posts.length,
                    itemBuilder: (context, index) {
                      final post = state.filteredPosts.isNotEmpty ? state.filteredPosts[index] : state.posts[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          child: ListTile(
                            leading: Text(post.id.toString()),
                            title: Text(post.title!),
                            subtitle: Text(post.body!),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
