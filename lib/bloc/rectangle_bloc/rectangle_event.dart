import 'package:equatable/equatable.dart';

class RectangleEvent extends Equatable {
  @override
  List<Object?> get props => [];

  
}

class Swwitch extends RectangleEvent{}
class Sllider extends RectangleEvent{
  final double sllider;
  Sllider(this.sllider);
}