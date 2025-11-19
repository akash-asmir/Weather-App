import 'package:weather/model_data/current_model.dart';
import 'package:weather/model_data/forecast_model.dart';
import 'package:weather/model_data/location_model.dart';

class AllWeatherDataModel{
  final LocationModel location;
  final CurrentModel current;
  final ForecastModel forecast;
  
  AllWeatherDataModel({
    required this.location,
    required this.current,
    required this.forecast,
});
  
  factory AllWeatherDataModel.fromJson(Map<String, dynamic>json){
    return AllWeatherDataModel(
        location: LocationModel.fromJson(json['location']?? {}),
        
        current: CurrentModel.fromJason(json['current']?? {}),
        
        forecast: ForecastModel.fromJason(json['forecast']?? {}),
    );
        
  }
}