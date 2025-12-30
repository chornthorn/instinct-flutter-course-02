import 'package:flutter_core/flutter.dart';

import '../providers/counter_provider.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  late CounterProvider _counterProvider;

  @override
  void onMounted() {
    _counterProvider = context.read<CounterProvider>();
    _counterProvider.addListener(() => _onStateChanged(_counterProvider.state));
  }

  void _onStateChanged(CounterState state) {}

  @override
  void onUnmounted() {
    _counterProvider.removeListener(
      () => _onStateChanged(_counterProvider.state),
    );
  }

  @override
  Widget build(BuildContext context) {
    print('build');

    final isLoading = context.select<CounterProvider, bool>(
      (notifier) => notifier.state.status == .loading,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter'),
        actions: [
          if (isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
      body: Center(
        child: Builder(
          builder: (context) {
            final state = context.watch<CounterProvider>().state;
            if (state.status == .loading) {
              return const CircularProgressIndicator();
            }

            if (state.status == .error) {
              return Text(state.error!);
            }

            return Text(state.counter.toString());
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: .end,
        crossAxisAlignment: .end,
        children: [
          FloatingActionButton(
            onPressed: () {
              context.read<CounterProvider>().increment();
            },
            child: const Icon(Icons.add),
          ),
          SizedBox(height: 16),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterProvider>().decrement();
            },
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
