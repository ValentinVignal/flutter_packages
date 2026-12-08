import 'package:riverpod/riverpod.dart';
import 'package:riverpod_state_provider/src/riverpod_state_provider.dart';
import 'package:test/test.dart';

void main() {
  test('It should create a riverpod state provider', () {
    final intProvider = RiverpodStateProvider((_) => 0);

    final container = ProviderContainer();

    expect(container.read(intProvider), 0);
    container.read(intProvider.notifier).state++;
    expect(container.read(intProvider), 1);

    container.read(intProvider.notifier).state = 2;
    expect(container.read(intProvider), 2);

    container.read(intProvider.notifier).update((state) => state + 1);
    expect(container.read(intProvider), 3);
  });
}
