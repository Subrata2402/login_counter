import 'package:flutter_riverpod/flutter_riverpod.dart';

// Counter provider - manages the counter state
final counterProvider = StateNotifierProvider<CounterNotifier, int>((ref) {
  return CounterNotifier();
});

// CounterNotifier class to manage counter state
class CounterNotifier extends StateNotifier<int> {
  CounterNotifier() : super(0);

  void increment() => state++;
  void decrement() => state--;
  void reset() => state = 0;
}
