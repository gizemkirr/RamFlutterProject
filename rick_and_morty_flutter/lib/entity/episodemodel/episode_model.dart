class EpisodeModel {

  int? id;
  String? name;
  String? air_date;
  String? episode;
  String? characters;
  String? url;
  String? created;

  EpisodeModel(
      this.id,
      this.name,
      this.air_date,
      this.episode,
      this.characters,
      this.url,
      this.created
      );

  factory EpisodeModel.fromJson(Map<String, dynamic> json) {
    return EpisodeModel(
        json["id"] as int?,
        json["name"] as String?,
        json["air_date"] as String?,
        json["episode"] as String?,
        json["characters"] as String?,
        json["url"] as String?,
        json["created"] as String?,
    );
  }

}