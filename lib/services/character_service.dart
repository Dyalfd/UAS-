import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pertemuan_12/models/character.dart';

class CharacterService {
  static const String _baseUrl = "https://rickandmortyapi.com/api/character";

  Future<List<Character>> getCharacter() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List results = jsonData['results'];

      return results
          .map((e) => Character.fromJson(e))
          .toList();
    } else {
      throw Exception("Gagal mengambil data character!");
    }
  }
}
