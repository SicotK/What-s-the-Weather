// Modèle :
class Weather {
  String? cityName;
  double? temp;
  double? wind;
  int? humidity;
  double? feelslike;
  int? pressure;
  double? speed;
  int? deg;
  int? tempMax;
  int? tempMin;

  Weather({
   this.cityName,
   this.temp,
   this.wind,
   this.humidity,
   this.feelslike,
   this.pressure,
   this.speed,
   this.deg,
   this.tempMax,
   this.tempMin,
  });

  // Fonction pour convertir le fichier JSON dans le modèle :
  Weather.fromJson(Map<String, dynamic> json){
    cityName = json["name"];
    temp = json["main"]["temp"];
    pressure = json["main"]["pressure"];
    humidity = json["main"]["humidity"];
    feelslike = json["main"]["feels_like"];
    tempMax = json["main"]["temp_max"];
    tempMin = json["main"]["temp_min"];
    speed = json["wind"]["speed"];
    deg = json["wind"]["deg"];
    }
}