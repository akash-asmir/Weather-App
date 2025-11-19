import 'package:flutter/material.dart';
import 'package:weather/weather/weather_home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black12),
      ),

      home: const homeWeather(),
    );
  }
}
//http://api.weatherapi.com/v1/forecast.json?key=72e7e4f689134be0b3640336252309'