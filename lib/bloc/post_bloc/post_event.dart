import 'package:equatable/equatable.dart';

abstract class PostEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchPostsEvent extends PostEvent {}

class SearchPostsEvent extends PostEvent {
  final String searchText;
  SearchPostsEvent({required this.searchText});
}
