import 'package:blocc/bloc/counter_bloc/counter_bloc.dart';
import 'package:blocc/bloc/counter_bloc/counter_event.dart';
import 'package:blocc/bloc/counter_bloc/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  late CounterBloc _counterBloc;
  @override
  void initState() {
    super.initState();
    _counterBloc = CounterBloc();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _counterBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Counter Screen')),
        body: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            print("build1");
            return Center(
              child: Text(
                '${state.counterValue}',
                style: const TextStyle(fontSize: 48),
              ),
            );
          },
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            BlocBuilder<CounterBloc, CounterState>(
              buildWhen: (previous, current) => false,
              builder: (context, state) {
                print("build2");

                return FloatingActionButton(
                  onPressed: () {
                    context.read<CounterBloc>().add(CounterIncremented());
                  },
                  child: const Icon(Icons.add),
                );
              },
            ),
            SizedBox(height: 10),
            BlocBuilder<CounterBloc, CounterState>(
              buildWhen: (previous, current) => false,
              builder: (context, state) {
                print("build3");

                return FloatingActionButton(
                  onPressed: () {
                    context.read<CounterBloc>().add(CounterDecremented());
                  },
                  child: const Icon(Icons.delete_rounded),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
