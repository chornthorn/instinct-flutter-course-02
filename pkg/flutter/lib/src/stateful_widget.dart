import 'package:flutter/material.dart' as f;

export 'package:flutter/material.dart' hide State, StatefulWidget;
export 'package:flutter/widgets.dart' hide State, StatefulWidget;
export 'package:flutter/cupertino.dart'
    hide State, StatefulWidget, RefreshCallback;
export 'package:flutter/foundation.dart';
export 'package:flutter/services.dart';

/// A base stateful widget that provides an [onMounted] lifecycle callback.
///
/// The [onMounted] callback is called after the first frame is built,
/// similar to React's useEffect or Vue's onMounted hooks.
abstract class StatefulWidget extends f.StatefulWidget {
  const StatefulWidget({super.key});
}

/// The state class for [StatefulWidget].
///
/// Override [onMounted] to perform initialization that requires
/// the widget to be fully built and mounted.
abstract class State<T extends StatefulWidget> extends f.State<T> {
  /// Called after the first frame is built.
  ///
  /// This is equivalent to:
  /// ```dart
  /// @override
  /// void initState() {
  ///   super.initState();
  ///   WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
  ///     // Your code here
  ///   });
  /// }
  /// ```
  void onMounted() {}

  /// Called when the widget is disposed.
  ///
  /// This is equivalent to:
  /// ```dart
  /// @override
  /// void dispose() {
  ///   // Your cleanup code here
  ///   super.dispose();
  /// }
  /// ```
  void onUnmounted() {}

  @override
  void initState() {
    super.initState();
    f.WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (mounted) {
        onMounted();
      }
    });
  }

  @override
  void dispose() {
    onUnmounted();
    super.dispose();
  }
}
