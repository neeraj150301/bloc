import 'package:blocc/bloc/favourite_bloc/favourite_bloc.dart';
import 'package:blocc/bloc/favourite_bloc/favourite_event.dart';
import 'package:blocc/bloc/favourite_bloc/favourite_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<FavouriteBloc>().add(LoadFavouritesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favourite Screen'),
        actions: [
          Visibility(
            visible: context
                .watch<FavouriteBloc>()
                .state
                .selectedItems
                .isNotEmpty,
            child: IconButton(
              onPressed: () {
                context.read<FavouriteBloc>().add(
                  DeleteSelectEvent(),
                );
              },
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
          ),
        ],
      ),
      body: BlocBuilder<FavouriteBloc, FavouriteState>(
        builder: (context, state) {
          switch (state.status) {
            case FavouriteStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case FavouriteStatus.error:
              return const Center(child: Text('Error loading favourites'));
            case FavouriteStatus.loaded:
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: state.favourites.length,
                  itemBuilder: (context, index) {
                    final favourite = state.favourites[index];
                    return Card(
                      child: ListTile(
                        leading: Checkbox(
                          value: state.selectedItems.contains(favourite),
                          onChanged: (value) {
                            context.read<FavouriteBloc>().add(
                              ToggleSelectEvent(favourite.id),
                            );
                          },
                        ),
                        title: Text(favourite.id.toString()),
                        subtitle: Text(favourite.value),
                        trailing: IconButton(
                          icon: Icon(
                            favourite.isFav ? Icons.star : Icons.star_border,
                            color: favourite.isFav
                                ? Colors.yellow
                                : Colors.white,
                          ),
                          onPressed: () {
                            context.read<FavouriteBloc>().add(
                              ToggleFavouriteEvent(favourite),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              );
          }
        },
      ),
    );
  }
}
