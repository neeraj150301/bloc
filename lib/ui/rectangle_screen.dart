import 'package:blocc/bloc/rectangle_bloc/rectangle_bloc.dart';
import 'package:blocc/bloc/rectangle_bloc/rectangle_event.dart';
import 'package:blocc/bloc/rectangle_bloc/rectangle_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RectangleScreen extends StatefulWidget {
  const RectangleScreen({super.key});

  @override
  State<RectangleScreen> createState() => _RectangleScreenState();
}

class _RectangleScreenState extends State<RectangleScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rectangle Screen')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Text('Switch'),
              BlocBuilder<RectangleBloc, RectangleState>(
                buildWhen: (previous, current) => previous.isOn != current.isOn,
                builder: (context, state) {
                  print('building switch');
                  return Switch(
                    value: state.isOn,
                    onChanged: (value) {
                      context.read<RectangleBloc>().add(Swwitch());
                    },
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Center(
            child: BlocBuilder<RectangleBloc, RectangleState>(
              buildWhen: (previous, current) =>
                  previous.sllider != current.sllider,
              builder: (context, state) {
                print('building container');
                return Container(
                  width: 200,
                  height: 100,
                  color: Colors.blue.withOpacity(state.sllider),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          BlocBuilder<RectangleBloc, RectangleState>(
            builder: (context, state) {
              return Slider(
                value: state.sllider,
                onChanged: (value) {
                  context.read<RectangleBloc>().add(Sllider(value));
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
