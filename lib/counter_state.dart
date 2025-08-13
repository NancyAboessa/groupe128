
sealed class CounterState {}

final class CounterInitial extends CounterState {}
final class IncrementState extends CounterState {}
final class DecrementState extends CounterState {}