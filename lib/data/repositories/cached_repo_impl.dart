import 'package:character_rick_and_morty/data/models/character.dart';

abstract class CachedRepoImpl {
  Future<List<Results>> onLoadData(String key);
  Future<List<Results>> onSaveData(String key, Results character);
  List<Results> sortDataByName(List<Results> favorites);
}
