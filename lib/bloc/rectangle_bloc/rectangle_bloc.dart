import 'package:bloc/bloc.dart';
import 'package:blocc/bloc/rectangle_bloc/rectangle_event.dart';
import 'package:blocc/bloc/rectangle_bloc/rectangle_state.dart';

class RectangleBloc extends Bloc<RectangleEvent, RectangleState> {
  RectangleBloc() : super(RectangleState()){
  on<Swwitch>(_switchstate);
on<Sllider>(_sliderstate);
  }


void _switchstate(Swwitch event, Emitter<RectangleState> emit) {
    emit(state.copyWith(isOn: !state.isOn));
}

void _sliderstate(Sllider event, Emitter<RectangleState> emit) {
    emit(state.copyWith(sllider: event.sllider));
  }
}