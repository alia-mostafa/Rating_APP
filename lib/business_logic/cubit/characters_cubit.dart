import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:flutter/material.dart';
import 'package:flutter_breaking/data/model/characters.dart';
import 'package:flutter_breaking/data/repos/character_rebo.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  final CharacterRepository characterRepository;
  List<Result>? characters;

  CharactersCubit(
    this.characterRepository,
  ) : super(CharactersInitial());

  List<Result>? getAllCharacters() {
    characterRepository.getAllCharacters().then((characters) {
      emit(CharactersLoaded(characters));
      this.characters = characters.cast<Result>();
    });
  
    return characters;
  }
}
