import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_flutter/entity/charactermodel/character_base_response.dart';
import 'package:rick_and_morty_flutter/entity/charactermodel/character_result_model.dart';
import 'package:rick_and_morty_flutter/repo/ram_repository.dart';

class ListScreenCubit extends Cubit<CharacterBaseResponse> {

  ListScreenCubit() : super(CharacterBaseResponse(null, <CharacterResultModel>[]));

  bool isLoading = false;
  int currentPage = 1;
  List<CharacterResultModel> allCharacters = [];

  var ramRepo = RAMDaoRepository();

  Future<void> characters() async {
    final list = await ramRepo.getCharacters(currentPage);
    allCharacters.addAll(list.results ?? []);
    emit(CharacterBaseResponse(list.info, allCharacters));
    currentPage++;
  }

}