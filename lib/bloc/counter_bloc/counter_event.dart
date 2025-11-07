
import 'package:equatable/equatable.dart';

class CounterEvent extends Equatable {
  
  @override
  List<Object?> get props => [];
}

class CounterIncremented extends CounterEvent {}

class CounterDecremented extends CounterEvent {}