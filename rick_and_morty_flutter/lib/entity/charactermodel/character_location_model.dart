class CharacterLocationModel{

  String? name;
  String? url;

  CharacterLocationModel(
    this.name,
    this.url
    );

  factory CharacterLocationModel.fromJson(Map<String, dynamic> json) {
    return CharacterLocationModel(json["name"] as String, json["url"] as String);
  }
}