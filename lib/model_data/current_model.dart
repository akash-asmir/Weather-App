import 'package:weather/model_data/condition_model.dart';

class CurrentModel {
  final String temp_c;
  final int wind_kph;
  final int humidity;
  final int feelslike_c;
  final ConditionModel condition;

  CurrentModel({
    required this.temp_c,
    required this.wind_kph,
    required this.humidity,
    required this.feelslike_c,
    required this.condition,
  });

  factory CurrentModel.fromJason(Map<String, dynamic>json){
    return CurrentModel(
        temp_c: json['temp_c']?.toString() ?? '',

      wind_kph: int.tryParse(json['wind_kph']?.toString() ?? '0') ?? 0,
      humidity: int.tryParse(json['humidity']?.toString() ?? '0') ?? 0,
      feelslike_c: int.tryParse(json['feelslike_c']?.toString() ??'0')?? 0,
//
      condition:
      ConditionModel.fromJson(json['condition']?? {}),

    );
  }
}