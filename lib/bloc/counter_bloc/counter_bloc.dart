import 'package:blocc/bloc/counter_bloc/counter_event.dart';
import 'package:blocc/bloc/counter_bloc/counter_state.dart';
import 'package:bloc/bloc.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState()) {
    on<CounterIncremented>(_incrementCounter);
    on<CounterDecremented>(_decrementCounter);
  }

  void _incrementCounter(CounterIncremented event, Emitter<CounterState> emit) {
    // print(state.counterValue);
    emit(state.copyWith(counterValue: state.counterValue + 1));
  }

  void _decrementCounter(CounterDecremented event, Emitter<CounterState> emit) {
    // print(state.counterValue);
    emit(state.copyWith(counterValue: state.counterValue - 1));
  }
}