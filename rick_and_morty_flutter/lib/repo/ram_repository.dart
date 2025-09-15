import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:rick_and_morty_flutter/entity/charactermodel/character_base_response.dart';

class RAMDaoRepository {

  Future<CharacterBaseResponse> getCharacters(int page) async {
    var url = Uri.parse("https://rickandmortyapi.com/api/character/?page=$page");
    var response = await http.get(url);
    if(response.statusCode == 200){
      return CharacterBaseResponse.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    }else{
      throw Exception("Karakterler yüklenemedi");
    }
  }

}