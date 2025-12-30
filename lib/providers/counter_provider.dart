import 'package:flutter_core/flutter.dart';

enum StateStatus { initial, loading, success, error }

@immutable
class CounterState extends Equatable {
  final int counter;
  final StateStatus status;
  final String? error;

  const CounterState({this.counter = 0, this.status = .initial, this.error});

  factory CounterState.initial() {
    return const CounterState(counter: 0);
  }

  CounterState loading() {
    return copyWith(status: .loading, error: null);
  }

  CounterState copyWith({int? counter, StateStatus? status, String? error}) {
    return CounterState(
      counter: counter ?? this.counter,
      status: status ?? this.status,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [counter, status, error];

  @override
  String toString() {
    return 'CounterState(counter: $counter, status: $status, error: $error)';
  }
}

class CounterProvider extends StateNotifier<CounterState> {
  CounterProvider() : super(CounterState.initial());

  int currentCounterValue = 0;

  Future<void> increment() async {
    // loading
    state = state.loading();

    try {
      // simulate delay
      await Future.delayed(const Duration(seconds: 1));

      if (currentCounterValue == 10) {
        throw Exception('Counter value is 10, cannot be incremented');
      }

      // success
      currentCounterValue++;
      state = state.copyWith(counter: currentCounterValue);
    } catch (e) {
      state = state.copyWith(error: e.toString(), status: .error);
    } finally {
      state = state.copyWith(status: .success);
    }
  }

  Future<void> decrement() async {
    // loading
    state = state.loading();

    try {
      // simulate delay
      await Future.delayed(const Duration(seconds: 1));

      // success
      currentCounterValue--;
      state = state.copyWith(counter: currentCounterValue);
    } catch (e) {
      state = state.copyWith(error: e.toString(), status: .error);
    } finally {
      state = state.copyWith(status: .success);
    }
  }
}
