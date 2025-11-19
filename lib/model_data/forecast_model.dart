import 'package:weather/model_data/forecast_coditionModel.dart';

class ForecastModel{
  final String date;
  final String maxtemp_c;
  final ConditionForecastModel condition;

  ForecastModel({

    required this.date,
    required this.maxtemp_c,
    required this.condition,
});
  factory ForecastModel.fromJason(Map<String,dynamic>json){
    return ForecastModel(
        date: json['data']?.toString() ?? '',
        maxtemp_c: json['maxtemp_c']?.toString()??'',

      condition:
        ConditionForecastModel.fromJson(
            json['forecast']?['forecastday']?[0]?['day']?['condition']
            as Map<String,dynamic>? ?? {}),

    );
  }
}


