import 'dart:convert';
import 'package:character_rick_and_morty/constant/url.dart';
import 'package:character_rick_and_morty/data/models/character.dart';
import 'package:character_rick_and_morty/data/repositories/character_repo_impl.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CharacterRepo implements CharacterRepoImpl {
  @override
  Future<Character> getCharacter(int page, String name) async {
    final uri = Uri.parse('$apiUrl?page=$page&name=$name');
    final cacheKey = 'characters_page_${page}_$name';
    final prefs = await SharedPreferences.getInstance();
    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonResult = json.decode(response.body);
        await prefs.setString(cacheKey, json.encode(jsonResult));
        return Character.fromJson(jsonResult);
      } else if (response.statusCode == 400) {
        throw Exception('Bad Request (400)');
      } else if (response.statusCode == 404) {
        throw Exception('Not Found (404)');
      } else {
        throw Exception('Internet error: ${response.statusCode}');
      }
    } catch (e) {
      final cached = prefs.getString(cacheKey);
      if (cached != null) {
        final jsonResult = json.decode(cached);
        return Character.fromJson(jsonResult);
      } else {
        throw Exception('No cache or internet error: ${e.toString()}');
      }
    }
  }
}
