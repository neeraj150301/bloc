import 'package:blocc/model/favourite_model.dart';
import 'package:equatable/equatable.dart';

enum FavouriteStatus { loading, loaded, error }

class FavouriteState extends Equatable {

  final List<FavouriteModel> favourites;
  final List<FavouriteModel> selectedItems;
  final FavouriteStatus status;

  const FavouriteState({
    this.favourites = const [],
    this.selectedItems = const [],
    this.status = FavouriteStatus.loading,
  });

  FavouriteState copyWith({
    List<FavouriteModel>? favourites,
    List<FavouriteModel>? selectedItems,
    FavouriteStatus? status,
  }) {
    return FavouriteState(
      favourites: favourites ?? this.favourites,
      selectedItems: selectedItems ?? this.selectedItems,
      status: status ?? this.status,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [favourites, selectedItems, status];

}