import 'package:rick_and_morty_flutter/entity/charactermodel/character_result_model.dart';
import 'package:rick_and_morty_flutter/entity/infomodel/info_model.dart';

class CharacterBaseResponse{

  InfoModel? info;
  List<CharacterResultModel>? results;

  CharacterBaseResponse(
      this.info,
      this.results,
      );

  factory CharacterBaseResponse.fromJson(Map<String, dynamic> json){
    var jsonArray = json["results"] as List;
    List<CharacterResultModel> resultsList = jsonArray.map((jsonArrayNesnesi) =>
        CharacterResultModel.fromJson(jsonArrayNesnesi)).toList();

    return CharacterBaseResponse(InfoModel.fromJson(json["info"] as Map<String, dynamic>), resultsList);
  }
}