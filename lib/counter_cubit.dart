import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_state.dart';


class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterInitial());

  int counter = 0;

  void incrementCounter() {
    counter++;
    emit(IncrementState());
  }
  void decrementCounter() {
    counter--;
    emit(DecrementState());
  }

}

