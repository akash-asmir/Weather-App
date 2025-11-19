class ConditionModel{
  final String text;
  final String icon;

  ConditionModel({
    required this.text,
    required this.icon,
});

  factory ConditionModel.fromJson(Map<String, dynamic>json){
    return ConditionModel(
        text: json['text'],
        icon: json['icon'],
    );
  }

}