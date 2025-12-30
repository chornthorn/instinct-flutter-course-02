import 'package:provider/provider.dart';

import 'state_notifier.dart';

/// A provider widget that provides a [StateNotifier] to its descendants.
///
/// This extends [ChangeNotifierProvider] and works specifically
/// with [StateNotifier] instances.
class StateNotifierProvider<T extends StateNotifier<Object>>
    extends ChangeNotifierProvider<T> {
  /// Creates a provider that creates the notifier lazily.
  StateNotifierProvider({
    super.key,
    required super.create,
    super.child,
    super.lazy,
    super.builder,
  });
}
