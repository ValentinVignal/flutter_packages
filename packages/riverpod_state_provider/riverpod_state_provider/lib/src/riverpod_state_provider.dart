import 'package:riverpod/riverpod.dart';

/// {@template riverpod_state_provider}
/// A provider that exposes a value that can be modified from outside.
///
/// It can be useful for very simple states, like a filter or the currently
/// selected item – which can then be combined with other providers or accessed
/// in multiple screens.
/// {@endtemplate}
class _RiverpodStateNotifier<T> extends Notifier<T> {
  /// {@macro riverpod_state_provider}
  _RiverpodStateNotifier._(this._build);

  final T Function(Ref) _build;

  @override
  T build() => _build(ref);

  @override
  T get state => super.state;

  @override
  set state(T state) {
    super.state = state;
  }

  /// Calls a function with the current [state] and assigns the result as the
  /// new state.
  ///
  /// This allows simplifying the syntax for updating the state when the update
  /// depends on the previous state, such that rather than:
  ///
  /// ```dart
  /// ref.read(provider.notifier).state = ref.read(provider.notifier).state + 1;
  /// ```
  ///
  /// we can do:
  ///
  /// ```dart
  /// ref.read(provider.notifier).update((state) => state + 1);
  /// ```
  void update(T Function(T) callback) => state = callback(state);
}

/// {@macro riverpod_state_provider}
extension type RiverpodStateProvider<T>._(
  NotifierProvider<_RiverpodStateNotifier<T>, T> _provider,
) implements NotifierProvider<_RiverpodStateNotifier<T>, T> {
  /// {@macro riverpod_state_provider}
  RiverpodStateProvider(T Function(Ref) build)
    : _provider = NotifierProvider(() => _RiverpodStateNotifier._(build));

  /// {@macro riverpod_state_provider}
  RiverpodStateProvider.autoDispose(T Function(Ref) build)
    : _provider = NotifierProvider.autoDispose(
        () => _RiverpodStateNotifier._(build),
      );
}
