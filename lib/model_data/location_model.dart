class LocationModel{

  final String name;
  final String country;
  final String localtime;

  LocationModel({
    required this.name,
    required this.country,
    required this.localtime,
});
  factory LocationModel.fromJson(Map<String, dynamic>json){
    return LocationModel(
        name: json['name']?.toString() ?? 'CoxsBazar',
        country: json['country']?.toString() ?? '',
        localtime: json['localtime']?.toString() ?? '');
  }

}