import 'package:flutter/material.dart';


Widget additionalInformation(String wind, String humidity, String pressure, String feelsLike) {

  TextStyle titleFont = const TextStyle(fontWeight: FontWeight.w600, fontSize: 18.0);
  TextStyle infoFont = const TextStyle(fontWeight: FontWeight.w400, fontSize: 18.0);

  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(18.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Vent",
                  style: titleFont,
                ),
                const SizedBox(height: 18.0),
                Text(
                  "Pression",
                  style: titleFont,
                ),
              ],
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  wind,
                  style: infoFont,
                ),
                const SizedBox(height: 18.0),
                Text(
                  pressure,
                  style: infoFont,
                ),
              ],
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Humidité",
                  style: titleFont,
                ),
                const SizedBox(height: 18.0),
                Text(
                  "Ressenti",
                  style: titleFont,
                ),
              ],
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  humidity,
                  style: infoFont,
                ),
                const SizedBox(height: 18.0),
                Text(
                  feelsLike,
                  style: infoFont,
                ),
              ],
            ),
          ],
        )
      ],

    ),
  );
}