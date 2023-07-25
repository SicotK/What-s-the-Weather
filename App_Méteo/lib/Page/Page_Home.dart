import 'package:daily_weather/Page/Search.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
                "asset/images/LogoPageAccueil.png"
            ),
            const Text("Bienvenue sur Daily Weather",
              style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'Vlogger'
              ),
            ),
            const Text("Application Méteo",
              style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'Vlogger'
              ),
            ),
            const Padding(padding: EdgeInsets.all(18)),
          ],
        )
    );
  }
}