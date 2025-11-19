class ConditionForecastModel{
  final String text;
  final String icon;

  ConditionForecastModel({
    required this.text,
    required this.icon,
});
  factory ConditionForecastModel.fromJson(Map<String, dynamic>json){
    return ConditionForecastModel(
        text: json['text']?.toString() ?? '',
        icon: json['icon']?.toString()?? '',
    );
  }
}