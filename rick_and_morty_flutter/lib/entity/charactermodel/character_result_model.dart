import 'package:rick_and_morty_flutter/entity/charactermodel/character_location_model.dart';
import 'package:rick_and_morty_flutter/entity/charactermodel/character_origin_model.dart';

class CharacterResultModel {

  int? id;
  String? name;
  String? status;
  String? species;
  String? type;
  String? gender;
  CharacterOriginModel? origin;
  CharacterLocationModel? location;
  String? image;
  List<String>? episode;
  String? url;
  String? created;

  CharacterResultModel(
      this.id,
      this.name,
      this.status,
      this.species,
      this.type,
      this.gender,
      this.origin,
      this.location,
      this.image,
      this.episode,
      this.url,
      this.created
      );

  factory CharacterResultModel.fromJson(Map<String, dynamic> json) {
    return CharacterResultModel(
      json["id"] as int?,
      json["name"] as String?,
      json["status"] as String?,
      json["species"] as String?,
      json["type"] as String?,
      json["gender"] as String?,
      CharacterOriginModel.fromJson(json["origin"] as Map<String, dynamic>),
      CharacterLocationModel.fromJson(json["location"] as Map<String, dynamic>),
      json["image"] as String?,
      (json["episode"] as List<dynamic>).map((e) => e as String).toList(),
      json["url"] as String?,
      json["created"] as String?
    );
  }
}