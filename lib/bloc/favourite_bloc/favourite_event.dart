import 'package:blocc/model/favourite_model.dart';
import 'package:equatable/equatable.dart';

class FavouriteEvent extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoadFavouritesEvent extends FavouriteEvent {}

class ToggleFavouriteEvent extends FavouriteEvent {
  final FavouriteModel favouriteItem;

  ToggleFavouriteEvent(this.favouriteItem);

  @override
  List<Object?> get props => [favouriteItem];
}

class ToggleSelectEvent extends FavouriteEvent {
  final int favouriteId;

  ToggleSelectEvent(this.favouriteId);

  @override
  List<Object?> get props => [favouriteId];
}

class DeleteSelectEvent extends FavouriteEvent {

  DeleteSelectEvent();

  @override
  List<Object?> get props => [];
}
