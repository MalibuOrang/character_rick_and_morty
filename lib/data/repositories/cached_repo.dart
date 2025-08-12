import 'dart:convert';

import 'package:character_rick_and_morty/data/models/character.dart';
import 'package:character_rick_and_morty/data/repositories/cached_repo_impl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CachedRepo implements CachedRepoImpl {
  @override
  List<Results> sortDataByName(List<Results> favorites) {
    favorites.sort((a, b) => a.name.compareTo(b.name));
    return favorites;
  }

  @override
  Future<List<Results>> onLoadData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(key) ?? [];
    final favorites = jsonList
        .map((jsonStr) => Results.fromJson(json.decode(jsonStr)))
        .toList();
    return favorites;
  }

  @override
  Future<List<Results>> onSaveData(String key, Results character) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(key) ?? [];
    final current = jsonList
        .map((jsonStr) => Results.fromJson(json.decode(jsonStr)))
        .toList();
    final exists = current.any((c) => c.id == character.id);
    final updated = exists
        ? current.where((c) => c.id != character.id).toList()
        : [...current, character];
    final updatedJsonList =
        updated.map((c) => json.encode(c.toJson())).toList();
    await prefs.setStringList(key, updatedJsonList);
    return updated;
  }
}
