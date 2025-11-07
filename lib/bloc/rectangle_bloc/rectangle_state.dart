import 'package:equatable/equatable.dart';

class RectangleState extends Equatable {
  final bool isOn;
  final double sllider;

  const RectangleState({this.isOn = false, this.sllider = 0.0});

RectangleState copyWith({bool? isOn, double? sllider}) {
    return RectangleState(isOn: isOn ?? this.isOn, sllider: sllider ?? this.sllider);
  }

  @override
  // TODO: implement props
  List<Object?> get props => [isOn, sllider];
  
}