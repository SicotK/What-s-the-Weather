import 'package:daily_weather/Widget/additional_information.dart';
import 'package:daily_weather/Widget/current_weather.dart';
import 'package:flutter/material.dart';

class Weather extends StatefulWidget {
  const Weather({super.key});

  @override
  State<Weather> createState() => _WeatherState();
}

class _WeatherState extends State<Weather> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          height: 20.0,
        ),
        currentWeather(Icons.wb_sunny_rounded, "22", "France"),
        const SizedBox(
          height: 40.0,
        ),
        const Text(
          "Informations détaillées",
          style: TextStyle(
            fontSize: 22.0,
            color: Colors.black54,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Divider(),
        const SizedBox(
          height: 20.0,
        ),
        additionalInformation("21", "54", "1007", "23"),
      ],
    );
  }
}