import 'package:character_rick_and_morty/bloc/character/character_bloc.dart';
import 'package:character_rick_and_morty/bloc/favourite/favourite_bloc.dart';
import 'package:character_rick_and_morty/bloc_observable.dart';
import 'package:character_rick_and_morty/data/repositories/cached_repo.dart';
import 'package:character_rick_and_morty/data/repositories/character_repo.dart';
import 'package:character_rick_and_morty/theme/theme.dart';
import 'package:character_rick_and_morty/ui/pages/home/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  Bloc.observer = CharacterBlocObservable();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => CharacterBloc(
            characterRepo: CharacterRepo(),
          ),
        ),
        BlocProvider(
          create: (_) => FavoriteBloc(
            cachedRepo: CachedRepo(),
          )..add(
              LoadFavorites(),
            ),
        ),
      ],
      child: const RickAndMorty(),
    ),
  );
}

class RickAndMorty extends StatelessWidget {
  const RickAndMorty({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Rick and Morty",
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const HomePage(),
    );
  }
}
