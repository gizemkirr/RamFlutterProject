class LocationResultModel {

  int? id;
  String? name;
  String? type;
  String? dimension;
  List<String>? residents;
  String? url;
  String? created;

  LocationResultModel(
      this.id,
      this.name,
      this.type,
      this.dimension,
      this.residents,
      this.url,
      this.created);

  factory LocationResultModel.fromJson(Map<String, dynamic> json){
    return LocationResultModel(
      json["id"] as int,
      json["name"] as String,
      json["type"] as String,
      json["dimension"] as String,
      json["residents"] as List<String>,
      json["url"] as String,
      json["created"] as String,
    );
  }

}