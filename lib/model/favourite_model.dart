import 'package:equatable/equatable.dart';

class FavouriteModel extends Equatable {
  int id;
  String value;
  bool isFav;
  bool isDeleting;

  @override
  List<Object?> get props => [id, value, isFav, isDeleting];

  FavouriteModel({
    required this.id,
    required this.value,
    this.isFav = false,
    this.isDeleting = false,
  });

  FavouriteModel copyWith({
    int? id,
    String? value,
    bool? isFav,
    bool? isDeleting,
  }) {
    return FavouriteModel(
      id: id ?? this.id,
      value: value ?? this.value,
      isFav: isFav ?? this.isFav,
      isDeleting: isDeleting ?? this.isDeleting,
    );
  }
}