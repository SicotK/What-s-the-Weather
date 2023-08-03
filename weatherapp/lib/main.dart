import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:location/location.dart';
import 'package:weatherapp/const/const.dart';
import 'package:weatherapp/models/forecast_result.dart';
import 'package:weatherapp/models/weather_data_daily.dart';
import 'package:weatherapp/models/weather_result.dart';
import 'package:weatherapp/network/open_weather_map_client.dart';
import 'package:weatherapp/state/state.dart';
import 'package:weatherapp/utils/utils.dart';
import 'package:weatherapp/widgets/fore_cast_tile_widget.dart';
import 'package:weatherapp/widgets/info_widget.dart';
import 'package:weatherapp/widgets/weather_title_widget.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Color(colorBg1)));



    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class ForecastTile extends StatelessWidget {
  final String imageUrl;
  final String temp;
  final String time;

  const ForecastTile({super.key,required this.imageUrl, required this.temp, required this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Image.network(
            imageUrl,
            height: 50,
            width: 50,
          ),
          Text(
            temp,
            style: const TextStyle(color: Colors.white),
          ),
          Text(
            time,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}


class _MyHomePageState extends State<MyHomePage> {
  final controller = Get.put(MyStateController());
  var location = Location();
  late StreamSubscription listener;
  late PermissionStatus permissionStatus;

  @override
  void initState(){

    super.initState();

    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((_) async{
      await enableLocationListener();
    });
  }

  @override
  void dispose() {
    listener.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: Obx(() => Container(

          decoration: const BoxDecoration(
            gradient: LinearGradient(
              tileMode: TileMode.clamp,
              begin: Alignment.topRight,
              end: Alignment.bottomRight,
              colors: [
                Color(colorBg1),
                Color(colorBg2)
              ]
            )
          ),
        
        child: controller.locationData.value.latitude != null ? FutureBuilder(
          future: OpenWeatherMapClient().getWeather(controller.locationData.value),
          builder: (context, snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator(color: Colors.white),);
          }
          else if(snapshot.hasError){
            return Center(child: Text(snapshot.error.toString(), style: const TextStyle(color: Colors.white),),);
          }
          else if(!snapshot.hasData){
            return const Center(child: Text('No Data', style: TextStyle(color: Colors.white),),);
          }
          else
          {
            var data = snapshot.data as weatherResults;
            return Column(
              mainAxisAlignment:  MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height/20,),
                WeatherTitleWidget(
                  context:context,
                  title: (data.name!= null && data.name!.isNotEmpty) ?
                  data.name : '${data.coord!.lat}/${data.coord!.lon}',
                  titleFontSize: 30.0,
                  subTitle:DateFormat('dd-MMM-yyyy')
                      .format(DateTime.now())),
                Center(child:
                  CachedNetworkImage(
                    imageUrl : buildIcon(data.weather![0]!.icon ?? ''),
                    height: 200,
                    width: 200,
                    fit: BoxFit.fill,
                    progressIndicatorBuilder: (context, url, downloadProgress) => const CircularProgressIndicator(),
                    errorWidget : (context, url, err) => const Icon(Icons.image, color: Colors.white,),
                  )
                ),
                WeatherTitleWidget(
                  context:context,
<<<<<<< HEAD
                  title:'${data.main!.temp!.toStringAsFixed(2)}°C' '\n' '${data.main!.fahrenheit!.toStringAsFixed(2)}°F',
=======
                  title:'${data.main!.temp}°C' '\n'  '${data.main!.fahtemp!.toStringAsFixed(2)}°F',
>>>>>>> fa8d729793c97fa58e0e24b318b830f8bbfd0435
                  titleFontSize: 60.0,
                  subTitle:'${data.weather![0]!.description}',
                  temps:'${data.main!.tempMin}°  ${data.main!.tempMax}°',
                  ),
                  
                const SizedBox(height: 30,),
                Row(
                  mainAxisAlignment:  MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(width: MediaQuery.of(context).size.width/8,),
                    InfoWidget(
                      icon: FontAwesomeIcons.wind,
                      text:'${data.wind!.speed}km'"/"'h'
                    ), //vent
                    InfoWidget(
                      icon: FontAwesomeIcons.cloud,
                      text:'${data.clouds!.all}'
                    ), //nuage
                    InfoWidget(
                      icon: FontAwesomeIcons.snowflake,
                      text: data.snow != null ? '${data.snow!.d1h}' : '0',
                    ),//neige
                    InfoWidget(
                      icon: FontAwesomeIcons.droplet,
                      text: '${data.main!.humidity}%',
                    ), //humidite
                    InfoWidget(
                      icon: Icons.speed ,
                      text: '${data.main!.pressure} Pa'
                    ), //pression
                    InfoWidget(
                      icon: FontAwesomeIcons.droplet,
                      text:'${data.humidity!}'
                    ),
                    
                    SizedBox(width: MediaQuery.of(context).size.width/8,),

                  ],
                ),
                const SizedBox(height: 30,),
                Expanded(child:
                FutureBuilder(
                  future: OpenWeatherMapClient().getForecastDays(controller.locationData.value),
                  builder: (context, snapshot){

                    if(snapshot.connectionState ==
                        ConnectionState.waiting){
                          return const Center(child: CircularProgressIndicator(color: Colors.white),);}
                    else if(snapshot.hasError){
                      return Center(child: Text(snapshot.error.toString(), style: const TextStyle(color: Colors.white),),);}
                    else if(!snapshot.hasData){
                      return const Center(child: Text('No Data', style: TextStyle(color: Colors.white),),);}
                    else{
                      var data = snapshot.data as ForecastDays;
                    return ListView.builder(
                      itemCount: 5,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index){
                        var item = data.list![index];
                        var days = ['Lun', 'Mar','Mer','Jeu','Ven'];
                        return  ForeCastTileWidget(
                          temps:'${item.main!.temp}',
                          imageUrl: buildIcon(item.weather![0].icon?? '', isBigSize: false),
                          temp: days[index],
                          time: DateFormat('HH:mm').format(
                            DateTime.fromMillisecondsSinceEpoch(
                              (0)*
                              1000)
                          ),
                        );
                      },
                    );
                  }
                  },
                ),
                


              ),
              const SizedBox(height: 30,),
                Expanded(child:
                FutureBuilder(
                  future: OpenWeatherMapClient().getForecast(controller.locationData.value),
                  builder: (context, snapshot){

                    if(snapshot.connectionState ==
                        ConnectionState.waiting){
                          return const Center(child: CircularProgressIndicator(color: Colors.white),);}
                    else if(snapshot.hasError){
                      return Center(child: Text(snapshot.error.toString(), style: const TextStyle(color: Colors.white),),);}
                    else if(!snapshot.hasData){
                      return const Center(child: Text('No Data', style: TextStyle(color: Colors.white),),);}
                    else{
                      var data = snapshot.data as ForecastResult;
                    return ListView.builder(
                      itemCount: data.list!.length ?? 0,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index){
                        var item = data.list![index];
                        return  ForeCastTileWidget(
                          temps:'${item.main!.tempMin}°  ${item.main!.tempMax}°',
                          imageUrl: buildIcon(item!.weather![0]!.icon?? '', isBigSize: false),
<<<<<<< HEAD
                          temp: '${item.main!.temp!.toStringAsFixed(2)}°C' '\n' '\n' '${item.main!.fahrenheit!.toStringAsFixed(2)}°F',
=======
                          temp: '${item.main!.temp}°C ${item.main!.fahtemp!.toStringAsFixed(2)}°F', 
>>>>>>> fa8d729793c97fa58e0e24b318b830f8bbfd0435
                          time: DateFormat('HH:mm').format(
                            DateTime.fromMillisecondsSinceEpoch(
                              (item.dt?? 0)*
                              1000)
                          ),
                        );
                      },
                    );
                  }
                  },
                ),
                


              )

              ]
            );
          }
        }) :
        const Center(child: Text('Waiting...', style: TextStyle(color: Colors.white)),),
      ))
    ),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    floatingActionButton: FloatingActionButton(
      onPressed: ()async {
        controller.locationData.value = await location.getLocation();
      },
      child: const Icon(Icons.refresh),
    ),
    
  );
}

Future<void> enableLocationListener() async{
  controller.isEnableLocation.value = await location.serviceEnabled();
  if(!controller.isEnableLocation.value){
    controller.isEnableLocation.value = await location.requestService();

    if(!controller.isEnableLocation.value){
      return;
    }
  }

  permissionStatus = await location.hasPermission();
  if(permissionStatus == PermissionStatus.denied){
    permissionStatus = await location.requestPermission();

    if(permissionStatus != PermissionStatus.granted){
      return;
    }

    controller.locationData.value = await location.getLocation();
    listener = location.onLocationChanged.listen((event) {
      
      // Because we use location to request Weather Data
      // So , we juste need to get the last location.

    });
  }
}

}
