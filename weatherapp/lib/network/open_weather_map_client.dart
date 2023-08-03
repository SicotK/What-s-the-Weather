import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:location/location.dart';
import 'package:weatherapp/const/const.dart';
import 'package:weatherapp/models/forecast_result.dart';
import 'package:weatherapp/models/weather_data_daily.dart';

import '../models/weather_result.dart';

class OpenWeatherMapClient{
  Future<weatherResults> getWeather(LocationData locationData) async{
    if(locationData.latitude != null && locationData.longitude != null){
      final res = await http.get(Uri.parse('$apiEndPoint/weather?lat=${locationData.latitude}&lon=${locationData.longitude}&units=metric&appid=$apiKey'));

      if(res.statusCode == 200){
        return weatherResults.fromJson(jsonDecode(res.body));
      }
      else{
      throw Exception('Bad Reques');
      }
    }
    else{
      throw Exception('Wrong Location');
    }
  }

  Future<ForecastResult> getForecast(LocationData locationData) async{
    if(locationData.latitude != null && locationData.longitude != null){
      final res = await http.get(Uri.parse('$apiEndPoint/forecast?lat=${locationData.latitude}&lon=${locationData.longitude}&units=metric&appid=$apiKey'));

      if(res.statusCode == 200){
        return ForecastResult.fromJson(jsonDecode(res.body));
      }
      else{
      throw Exception('Bad Reques');
      }
    }
    else{
      throw Exception('Wrong Location');
    }
  }
  
  Future<ForecastDays> getForecastDays(LocationData locationData) async{
    if(locationData.latitude != null && locationData.longitude != null){
      final res = await http.get(Uri.parse('$apiEndPoint/forecast?lat=${locationData.latitude}&lon=${locationData.longitude}&units=metric&appid=$apiKey'));

      if(res.statusCode == 200){
        return ForecastDays.fromJson(jsonDecode(res.body));
      }
      else{
      throw Exception('Bad Reques');
      }
    }
    else{
      throw Exception('Wrong Location');
    }
  }
}
