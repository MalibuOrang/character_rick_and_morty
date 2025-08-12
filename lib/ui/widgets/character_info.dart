import 'package:character_rick_and_morty/data/models/character.dart';
import 'package:flutter/material.dart';

class CharacterInfo extends StatelessWidget {
  final Results result;
  const CharacterInfo({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return SizedBox(
      width: MediaQuery.of(context).size.width / 2,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Species:',
                style: theme.displaySmall,
              ),
              const SizedBox(
                height: 2,
              ),
              Text(
                result.species,
                style: theme.bodySmall,
              )
            ],
          ),
          Column(
            children: [
              Text(
                'Gender:',
                style: theme.displaySmall,
              ),
              const SizedBox(
                height: 2,
              ),
              Text(
                result.gender,
                style: theme.bodySmall,
              )
            ],
          ),
        ],
      ),
    );
  }
}
