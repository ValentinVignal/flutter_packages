[![codecov](https://codecov.io/gh/ValentinVignal/flutter_packages/branch/main/graph/badge.svg?flag=riverpod_state_provider&token=RHOGQ3VEW2)](https://app.codecov.io/gh/ValentinVignal/flutter_packages/tree/main/packages%2Friverpod_state_provider%2Friverpod_state_provider)

# Riverpod State Provider

A small wrapper around Riverpod's `NotifierProvider` for simple states that can be changed from outside, such as a filter, a toggle, a counter or the selected item.

It replaces the `Notifier` class you would otherwise write by hand with a single line.

## Why?

In Riverpod 3, `StateProvider` is a legacy API: you have to import it from `package:riverpod/legacy.dart`. The suggested replacement is a `NotifierProvider`, which needs a whole class even when all you want is a value you can read and write:

```dart
class SelectedTab extends Notifier<int> {
  @override
  int build() => 0;

  void set(int value) => state = value;
}

final selectedTabProvider = NotifierProvider<SelectedTab, int>(SelectedTab.new);
```

With `riverpod_state_provider`, the same provider takes one line:

```dart
final selectedTabProvider = RiverpodStateProvider((ref) => 0);
```

## Getting started

```sh
dart pub add riverpod_state_provider
```

## Usage

### Define a provider

```dart
import 'package:riverpod_state_provider/riverpod_state_provider.dart';

final counterProvider = RiverpodStateProvider((ref) => 0);
```

The callback builds the initial state. It receives a `Ref`, so the initial state can depend on other providers:

```dart
final pageSizeProvider = RiverpodStateProvider(
  (ref) => ref.watch(settingsProvider).defaultPageSize,
);
```

As with any `Notifier`, when a provider watched in the callback changes, the state is rebuilt from the callback.

### Auto dispose

Use `RiverpodStateProvider.autoDispose` to reset the state once nothing listens to the provider:

```dart
final searchQueryProvider = RiverpodStateProvider.autoDispose((ref) => '');
```

### Read the state

```dart
final count = ref.watch(counterProvider);
```

### Change the state

Assign the new value to `state` on the notifier:

```dart
ref.read(counterProvider.notifier).state = 42;
ref.read(counterProvider.notifier).state++;
```

When the new value depends on the previous one, use `update`:

```dart
ref.read(counterProvider.notifier).update((count) => count + 1);
```

### Full example

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_state_provider/riverpod_state_provider.dart';

final counterProvider = RiverpodStateProvider.autoDispose((ref) => 0);

void main() => runApp(const ProviderScope(child: MaterialApp(home: Counter())));

class Counter extends ConsumerWidget {
  const Counter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(child: Text('${ref.watch(counterProvider)}')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(counterProvider.notifier).state++,
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

## When to use it

Use `RiverpodStateProvider` for small, self-contained values whose changes need no logic beyond "set this value".

When the state comes with business logic (validation, side effects or several operations), write a regular `Notifier` with meaningful methods instead.
