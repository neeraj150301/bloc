import 'package:blocc/model/favourite_model.dart';

class FavouriteRepo {

  Future<List<FavouriteModel>> getFavourites() async {
    // Simulate a network/database delay
    await Future.delayed(Duration(seconds: 3));
    return List.of(_generateList(10));
  }
  
  List<FavouriteModel> _generateList(int length) {
    return List.generate(
      length,
      (index) => FavouriteModel(
        id: index,
        value: 'Item $index',
      ),
    );
  }
}
