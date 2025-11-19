import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:weather/main.dart';
import 'package:http/http.dart' as http;
import 'package:weather/model_data/all_weather_data_model.dart';
void main(){
  runApp(const MyApp());
}
class homeWeather extends StatefulWidget {
  const homeWeather({super.key});

  @override
  State<homeWeather> createState() => _homeWeatherState();
}

class _homeWeatherState extends State<homeWeather> {

AllWeatherDataModel? weatherData;
  Future<void>fatchdata ()async{
                                  print('farchdata() called');

    String path = '/forecast.json';
    String key = '72e7e4f689134be0b3640336252309';
    String q = 'dhaka';
    final response = await http.get(Uri.parse('http://api.weatherapi.com/v1$path?key=$key&q=$q'));

   if(response.statusCode==200){
     print('Success');

      final jsondata = jsonDecode(response.body);
      setState(() {
        weatherData = AllWeatherDataModel.fromJson(jsondata);
      });
     // print('city ${weatherData!.current.temp_c}');
    }
   else{
print('failed');
   }
}


@override
  void initState() {
    // TODO: implement initState
    super.initState();
    fatchdata();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
    backgroundColor: const Color(0xFF00C0E1F),
      appBar: AppBar(
        toolbarHeight: 40,
        backgroundColor: Colors.white10 ,
        leading: Icon(Icons.menu,color: Colors.white,),
        actions: [
          Icon(Icons.light_mode_outlined,color: Colors.white,),
          SizedBox(width:45,
              child: Icon(Icons.nightlight_round_outlined,color: Colors.blue,)),
        ],
        // actions: [
        //   Switch(dragStartBehavior: DragStartBehavior.start,value:false,
        // onChanged: null),
        // ],
      ),

     body: weatherData == null ?
         Center(
             child: const CircularProgressIndicator()): SingleChildScrollView(
               child: Column(
                           children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 25,
                  ),
                  child: Center(
                    child: Text(weatherData!.location.name,
                      style: TextStyle(color: Colors.white,
                      fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),),
                  ),
                ),
                SizedBox(height: 7,),
                Text('Today.! ${weatherData!.location.localtime}',
                style: TextStyle(color: Colors.grey, fontSize: 12,),),
                SizedBox(height: 30,),
                           Image.network('https://cdn.weatherapi.com/weather/64x64/day/113.png',),
               
                           //  Image.network("https:${weatherData!.forecast.}")
                SizedBox(height: 30,),
               
                Text('${weatherData!.current.temp_c}\u00B0',
                  style:TextStyle(color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold) ,),
                
                // Text(weatherData!.forecast.condition.text,
                // style: TextStyle(color: Colors.white),)
                SizedBox(height: 6,),
                Text('Sunny',style: TextStyle(color: Colors.white,
                fontSize: 15),),
               
                SizedBox(height: 30,),
               
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
               
                    Text('Feels Like',style: TextStyle(color: Colors.grey,)),
                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text('Wind',style: TextStyle(color: Colors.grey,)),
                    ),
                    Text('Humidity',style: TextStyle(color: Colors.grey,)),
                  ],
                ),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('${weatherData!.current.humidity}\u00B0',style: TextStyle(color: Colors.white,)),
                    Text('${weatherData!.current.temp_c}km/h',style: TextStyle(color: Colors.white,)),
                    Text('${weatherData!.current.humidity}%',style: TextStyle(color: Colors.white,)),
               
                  ],
                ),
                SizedBox(height: 30,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 100),
                      child: Text('Today',style: TextStyle(color: Colors.white),),
                    ),
                    // // GestureDetector(
                    // //   onTap:(){} //MaterialRouting...// )
                    Padding(
                      padding: const EdgeInsets.only(left: 90),
                      child: Text('View Full Report',style: TextStyle(color: Colors.blue),),
                    ),
                  ],
                ),
                SizedBox(height: 17,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Image.network('https://cdn.weatherapi.com/weather/64x64/day/113.png'),
                    Image.network('https://cdn.weatherapi.com/weather/64x64/day/113.png'),
                    Image.network('https://cdn.weatherapi.com/weather/64x64/day/113.png'),
                    Image.network('https://cdn.weatherapi.com/weather/64x64/day/113.png'),
               
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('12:00 AM',style: TextStyle(color: Colors.grey,fontSize: 10),),
                    Text('01:00 AM',style: TextStyle(color: Colors.grey,fontSize: 10),),
                    Text('02:00 AM',style: TextStyle(color: Colors.grey,fontSize: 10),),
                    Text('03:00 AM',style: TextStyle(color: Colors.grey,fontSize: 10),),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('30 \u00B0',style: TextStyle(color: Colors.white,fontSize: 15),),
                    Text('29 \u00B0',style: TextStyle(color: Colors.white,fontSize: 15),),
                    Text('34 \u00B0',style: TextStyle(color: Colors.white,fontSize: 15),),
                    Text('31 \u00B0',style: TextStyle(color: Colors.white,fontSize: 15),),
                  ],
                )
                           ],
                          ),
             ),
    );
  }
}
