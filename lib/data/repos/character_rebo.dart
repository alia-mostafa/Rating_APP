import 'package:flutter_breaking/data/model/characters.dart';
import 'package:flutter_breaking/data/web/characters_web.dart';

class CharacterRepository {
 final CharactersWeb charactersWeb;

  CharacterRepository(this.charactersWeb);

  Future<List<Result>> getAllCharacters() async {
   final characters = await charactersWeb.getAllCharacters();
    return characters.map((character) => Result.fromJson(character)).toList();
  }
}