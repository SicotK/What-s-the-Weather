import 'package:http/http.dart' as http;
import 'package:daily_weather/Model/weather_model.dart';
import 'dart:convert';

class WeatherApiClient{
  Future<Weather>? getCurrentWeahter(String? location) async{
    var endpoint = Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$location&appid=3e8302753b222482e58a8006e1cf15fe&units=metric");

    var response = await http.get(endpoint);
    var body = jsonDecode(response.body);
    print(Weather.fromJson(body));
    return Weather.fromJson(body);
  }
}
