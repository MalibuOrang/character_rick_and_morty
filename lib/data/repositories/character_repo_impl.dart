import 'package:character_rick_and_morty/data/models/character.dart';

abstract class CharacterRepoImpl {
  Future<Character> getCharacter(int page, String name);
}
