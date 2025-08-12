import 'package:character_rick_and_morty/bloc/favourite/favourite_bloc.dart';
import 'package:character_rick_and_morty/data/repositories/character_repo.dart';
import 'package:character_rick_and_morty/ui/widgets/character_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavouritePage extends StatelessWidget {
  FavouritePage({
    super.key,
  });

  final repository = CharacterRepo();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "Favorite",
          style: theme.textTheme.headlineSmall,
        ),
        centerTitle: true,
        backgroundColor: theme.appBarTheme.backgroundColor,
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<FavoriteBloc, FavoriteState>(
              builder: (context, state) {
                if (state is FavoriteInitial) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (state is FavoriteLoaded && state.favorites.isNotEmpty) {
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemBuilder: (context, index) {
                      final result = state.favorites[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: CharacterListTile(result: result),
                      );
                    },
                    separatorBuilder: (_, __) => const SizedBox(height: 5),
                    itemCount: state.favorites.length,
                  );
                } else {
                  return Center(
                    child: Text(
                      "No Favorites",
                      style: theme.textTheme.bodyMedium,
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
