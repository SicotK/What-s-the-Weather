// Import Packages :
import 'package:daily_weather/Services/weather_api_client.dart';
import 'package:flutter/material.dart';

// Import Pages :
import 'Page/History.dart';
import 'Page/Page_Home.dart';
import 'Page/Search.dart';

//Démarrage de l'application :
void main() {
  runApp(const DailyWeather());
}

class DailyWeather extends StatefulWidget {
  const DailyWeather({super.key});

  @override
  State<DailyWeather> createState() => _DailyWeatherState();
}

class _DailyWeatherState extends State<DailyWeather> {

  WeatherApiClient client = WeatherApiClient();
  @override
  void initState() {
    super.initState();
    client.getCurrentWeahter("Martinique");
  }

  // Déplacement dans la barre de navigation :
  int _currentIndex = 0;

  setCurrentIndex(int index) {
    setState(() {
      _currentIndex= index;
    });
  }

  // Personnalisation Apparence Pages :
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: [
            const Text('Acceuil'),
            const Text('Recherche'),
            const Text('Historique'),
          ][_currentIndex],
          centerTitle: true,
          elevation: 0.0,
          leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu),
          color: Colors.white,
          ),
        ),
        body: [
          const HomePage(),
          const Search(),
          const History(),
        ][_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setCurrentIndex(index),
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey[700],
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Acceuil'
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Recherche'
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.history),
                label: 'Historique'
            ),
          ],
        ),
      ),
    );
  }
}


