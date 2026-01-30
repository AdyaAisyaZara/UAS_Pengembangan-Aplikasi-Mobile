import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tugas_2/models/character.dart';

class CharacterService {
  static const String _url =
      'https://hp-api.onrender.com/api/characters';

  Future<List<Character>> getCharacter() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);

      return data.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;

        final mappedData = {
          
          "id": index.toString(),

          "name": item["name"] ?? "-",
          "alternate_names": item["alternate_names"] ?? [],
          "species": item["species"] ?? "-",
          "gender": item["gender"] ?? "-",
          "house": item["house"] ?? "-",
          "dateOfBirth": item["dateOfBirth"] ?? "-",
          "yearOfBirth": item["yearOfBirth"] ?? 0,
          "wizard": item["wizard"] ?? false,
          "ancestry": item["ancestry"] ?? "-",
          "eyeColour": item["eyeColour"] ?? "-",
          "hairColour": item["hairColour"] ?? "-",
          "image": item["image"] ?? "",
        };

        return Character.fromJson(mappedData);
      }).toList();
    } else {
      throw Exception("Gagal mengambil data character");
    }
  }

  Future<Character> getCharacterDetail(String id) async {
    final characters = await getCharacter();
    return characters.firstWhere((c) => c.id == id);
  }
}