import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_practice/ui/views/home/home_viewmodel.dart';

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<CounterViewModel>.reactive(
      viewModelBuilder: () => CounterViewModel(),
      builder: (context, model, child) {
        return Scaffold(
          appBar: AppBar(title: const Text('Stacked Counter')),
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(" This button Pushed many times:",
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                Text(
                  model.counter.toString(),
                  style: const TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),
          ),
          floatingActionButton: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(onPressed: model.decrement,
              child: const Icon(Icons.remove),
              ),
              const SizedBox(width: 7),
              FloatingActionButton(onPressed: model.increment,
              child: const Icon(Icons.add),
              ),
            ],
          ),
        );
      } ,
    );
  }
}