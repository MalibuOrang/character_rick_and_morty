import 'package:character_rick_and_morty/bloc/character/character_bloc.dart';
import 'package:character_rick_and_morty/data/repositories/character_repo.dart';
import 'package:character_rick_and_morty/ui/pages/search/search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CharacterPage extends StatelessWidget {
  final repository = CharacterRepo();
  CharacterPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          "Rick and Morty",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: theme.appBarTheme.backgroundColor,
      ),
      body: BlocProvider(
        create: (context) => CharacterBloc(characterRepo: repository),
        child: const SearchPage(),
      ),
    );
  }
}
