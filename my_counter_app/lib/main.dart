import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:my_counter_app/counter.dart';

void main() {
  runApp(ProviderScope(child: MainApp()));
}

class MainApp extends HookWidget {
  const MainApp({Key? key}) : super(key: key);

  final provider = StateNotifierProvider<CounterNotifier, CounterModel>(
    (ref) => CounterNotifier(),
  );

  @override
  Widget build(BuildContext context) {
    final counterModel = useProvider(provider, context);

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('My Counter APP')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('You have pushed the button this many times:'),
              CounterTextWidget(),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.read(provider.notifier).increment();
          },
          tooltip: 'Increment',
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}

class CounterTextWidget extends HookWidget {
  const CounterTextWidget({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final counterModel = useProvider(provider);
    return Text(
      '${counterModel.count}',
      style: Theme.of(context).textTheme.headlineMedium,
    );
  }
}
