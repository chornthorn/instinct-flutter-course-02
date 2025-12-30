import 'package:flutter/foundation.dart';

/// Base notifier class for managing state.
///
/// This provides a generic state management pattern using ValueNotifier.
/// Subclasses should extend this and provide their specific state type.
abstract class StateNotifier<T> extends ValueNotifier<T> {
  StateNotifier(super.state);

  /// Get the current state.
  T get state => value;

  /// Set the current state.
  set state(T state) {
    value = state;
  }
}
