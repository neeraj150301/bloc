import 'package:blocc/bloc/counter_bloc/counter_bloc.dart';
import 'package:blocc/bloc/favourite_bloc/favourite_bloc.dart';
import 'package:blocc/bloc/post_bloc/post_bloc.dart';
import 'package:blocc/bloc/rectangle_bloc/rectangle_bloc.dart';
import 'package:blocc/repository/favourite_repo.dart';
import 'package:blocc/repository/post_repo.dart';
import 'package:blocc/ui/counter_screen.dart';
import 'package:blocc/ui/favourite_screen.dart';
import 'package:blocc/ui/post_screen.dart';
import 'package:blocc/ui/rectangle_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // BlocProvider(create: (context) => CounterBloc()),
        BlocProvider(create: (context) => RectangleBloc()),
        BlocProvider(create: (context) => FavouriteBloc(FavouriteRepo())),
        BlocProvider(create: (context) => PostBloc(PostRepo())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        title: 'Flutter Demo',
        theme: ThemeData(
          brightness: Brightness.dark,
          // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const CounterScreen(),
      ),
    );
  }
}
