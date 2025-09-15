class CharacterOriginModel {

  String? name;
  String? url;

  CharacterOriginModel(
      this.name,
      this.url
      );

  factory CharacterOriginModel.fromJson(Map<String, dynamic> json) {
    return CharacterOriginModel(json["name"] as String, json["url"] as String);
  }
}