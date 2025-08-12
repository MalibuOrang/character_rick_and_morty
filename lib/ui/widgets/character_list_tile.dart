import 'package:cached_network_image/cached_network_image.dart';
import 'package:character_rick_and_morty/bloc/favourite/favourite_bloc.dart';
import 'package:character_rick_and_morty/data/models/character.dart';
import 'package:character_rick_and_morty/ui/widgets/character_info.dart';
import 'package:character_rick_and_morty/ui/widgets/character_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CharacterListTile extends StatelessWidget {
  final Results result;
  const CharacterListTile({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(15.0),
      child: Container(
        height: MediaQuery.of(context).size.height / 7,
        color: const Color.fromRGBO(86, 86, 86, 0.8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: result.image,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              placeholder: (context, url) => const CircularProgressIndicator(
                color: Colors.grey,
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 20, bottom: 5, right: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            result.name,
                            overflow: TextOverflow.ellipsis,
                            style: theme.bodyMedium,
                          ),
                        ),
                        BlocBuilder<FavoriteBloc, FavoriteState>(
                          builder: (context, state) {
                            final isFavorite = state is FavoriteLoaded &&
                                state.favorites
                                    .any((fav) => fav.id == result.id);
                            return AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              transitionBuilder: (child, animation) {
                                return ScaleTransition(
                                  scale: animation,
                                  child: child,
                                );
                              },
                              child: IconButton(
                                key: ValueKey(isFavorite),
                                icon: Icon(
                                  isFavorite ? Icons.star : Icons.star_border,
                                  color:
                                      isFavorite ? Colors.yellow : Colors.grey,
                                ),
                                onPressed: () {
                                  context.read<FavoriteBloc>().add(
                                        ToggleFavorite(
                                          result,
                                        ),
                                      );
                                },
                              ),
                            );
                          },
                        )
                      ],
                    ),
                    CharacterStatus(
                      liveState: result.status == 'Alive'
                          ? LiveState.alive
                          : result.status == 'Dead'
                              ? LiveState.dead
                              : LiveState.unknown,
                    ),
                    const SizedBox(height: 10),
                    CharacterInfo(result: result),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
