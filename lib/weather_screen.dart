import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/secret.dart';
import 'additonal_information.dart';
import 'forest_card.dart';



class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {

    Future getCurrentWeather() async{

    try {
      String cityname = 'London'; 
      final result = await http.get(
        Uri.parse('https://api.openweathermap.org/data/2.5/forecast?q=$cityname&APPID=$apiKey'),
      );

      final data = jsonDecode(result.body);

      if(data['cod'] != "200" ){
        throw 'Some unexpected error occured';
      }
      return data;
      // data['list'][0]['main']['temp'];

    }catch(e){
      throw e.toString();
  }

    
}

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: const Text('Weahter App', style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
        ),
        centerTitle: true,
        actions: [
          IconButton( // We can also use 'GestureDetector' or 'InkWell' button to do the same thing
            onPressed: ()
              {
                setState(() {

                });
              },
             
        icon: Icon(Icons.refresh),
        ),
        ],
      ),


      body: FutureBuilder(
        future: getCurrentWeather(),
        builder: (context,snapshot) {

          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child: const CircularProgressIndicator());
          }

          if(snapshot.hasError){
            return Center(child: Text(snapshot.error.toString()));
          }

          final data = snapshot.data!;
          
          final currentData = data['list'][0]; 
          final currentTemp = currentData['main']['temp'];
          final currentSky = currentData['weather'][0]['main'];
          final currentPressure = currentData['main']['pressure'];
          final currentHumidiy = currentData['main']['humidity'];
          final currentWindSpeed = currentData['wind']['speed']; 


          return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 150),
            child: Column(
            
              crossAxisAlignment: CrossAxisAlignment.start,
            
              children: [
                // Main Card
                    SizedBox(height: 25,),
            
                   SizedBox(
                    width: double.infinity,
                     child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 10,
                            sigmaY: 10,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(25),
                            child: Column(
                              children: [
                                Text(
                                  '$currentTemp K',
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Icon(
                                  (currentSky == 'Clouds' || currentSky == 'Rain')? Icons.cloud : Icons.sunny,
                                  size: 64,
                                ),
                                Text(
                                  currentSky,
                                  style: TextStyle(
                                    fontSize: 25
                                  ) ,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                
                const SizedBox(height: 25),
            
                Text(
                  'Hourly Forecast',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            
                const SizedBox(height: 25),
            
                
                SizedBox(
                  height: 200,

                  child: ListView.builder(
                    itemCount: 8,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context,index){
                      final hourlyForecast = data['list'][index];
                      final hourlySky = data['list'][index]['weather'][0]['main'];
                      final hourlyTemp = hourlyForecast['main']['temp'].toString();

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: ForecastCard(
                            time: hourlyForecast['dt_txt'].toString().substring(10,16),
                            temperature: hourlyTemp,
                            icon: hourlySky == 'Clouds' || hourlySky == 'Rain'? Icons.cloud: Icons.sunny,
                        ),
                      );
                    },
                  ),
                ),
            
                  const SizedBox(height: 25),
            
                Text(
                  'Additional Information',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            
                  const SizedBox(height: 10),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    AdditionalInformation(
                      icon: Icons.water_drop,
                      label: 'Humidity',
                      value: currentHumidiy.toString(),
                    ),
                    AdditionalInformation(
                      icon: Icons.air,
                      label: 'Wind Speed',
                      value: currentWindSpeed.toString(),
                    ),
                    AdditionalInformation(
                      icon: Icons.beach_access,
                      label: 'Pressure',
                      value: currentPressure.toString(),
                    ),
                    
            
                  ],
                ),
              ],
            ),
          ),
        );
        },
      ),
    );
  }
}



