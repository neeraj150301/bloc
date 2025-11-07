import 'package:blocc/bloc/favourite_bloc/favourite_event.dart';
import 'package:blocc/bloc/favourite_bloc/favourite_state.dart';
import 'package:blocc/model/favourite_model.dart';
import 'package:blocc/repository/favourite_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteState> {
  List<FavouriteModel> favList = [];
  List<FavouriteModel> tempList = [];
  final FavouriteRepo favouriteRepo;

  FavouriteBloc(this.favouriteRepo) : super(FavouriteState()) {
    on<LoadFavouritesEvent>(_loadFavourites);
    on<ToggleFavouriteEvent>(_toggleFavourite);
    on<ToggleSelectEvent>(_toggleSelect);
    on<DeleteSelectEvent>(_deleteSelect);
  }

  void _loadFavourites(
    LoadFavouritesEvent event,
    Emitter<FavouriteState> emit,
  ) async {
    favList = await favouriteRepo.getFavourites();
    emit(
      state.copyWith(
        favourites: List.from(favList),
        status: FavouriteStatus.loaded,
      ),
    );
  }

  void _toggleFavourite(
    ToggleFavouriteEvent event,
    Emitter<FavouriteState> emit,
  ) {
    final index = favList.indexWhere(
    (favourite) => event.favouriteItem.id == favourite.id,
  );final tempIndex = tempList.indexWhere(
    (favourite) => event.favouriteItem.id == favourite.id,
  );
    if (index != -1) {
    final updatedItem = favList[index].copyWith(
      isFav: !favList[index].isFav,
    );

    favList[index] = updatedItem;

    emit(state.copyWith(favourites: List.from(favList)));

   }
  if (tempIndex != -1) {
      tempList[tempIndex] = tempList[tempIndex].copyWith(
        isFav: !tempList[tempIndex].isFav,
      );

      emit(state.copyWith(selectedItems: List.from(tempList)));
    }
  }

  void _toggleSelect(
    ToggleSelectEvent event,
    Emitter<FavouriteState> emit,
  ) {
    FavouriteModel selectedItem = favList.firstWhere(
      (favourite) => event.favouriteId == favourite.id,
    );
    if (tempList.contains(selectedItem)) {
      tempList.remove(selectedItem);
    } else {
      tempList.add(selectedItem);
    }
    emit(state.copyWith(selectedItems: List.from(tempList)));
  }

  void _deleteSelect(
    DeleteSelectEvent event,
    Emitter<FavouriteState> emit,
  ) {
    for (var favourite in tempList){
      favList.removeWhere((item) => favourite.id == item.id);
    }
    tempList.clear();
    emit(
      state.copyWith(
        favourites: List.from(favList),
        selectedItems: List.from(tempList),
      ),
    );
  }
}
