import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:weatherapp/const/const.dart';
import 'package:weatherapp/widgets/fore_cast_tile_widget.dart';
import 'package:weatherapp/widgets/info_widget.dart';

import 'widgets/weather_title_widget.dart';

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

class _MyHomePageState extends State<MyHomePage> {
 
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: Container(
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
        
        child: Column(
          mainAxisAlignment:  MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height/20,),
            WeatherTitleWidget(
              context:context,
              title:'New York',
              titleFontSize: 30.0,
              subTitle:DateFormat('dd-MMM-yyyy').format(DateTime.now(),)
            ),
            Center(child:
              CachedNetworkImage( 
                imageUrl : 'https://openweathermap.org/img/wn/11d@4x.png',
                height: 200,
                width: 200,
                fit: BoxFit.fill,
                progressIndicatorBuilder: (context, url, downloadProgress) => const CircularProgressIndicator(),
                 errorWidget : (context, url, err) => const Icon(Icons.image, color: Colors.white,), 
              )
            ),
            WeatherTitleWidget(
              context:context,
              title:'28°C',
              titleFontSize: 60.0,
              subTitle:'Light Rain'
            ),
            const SizedBox(height: 30,),
            Row(
              mainAxisAlignment:  MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: MediaQuery.of(context).size.width/8,),
                InfoWidget(
                  icon: FontAwesomeIcons.wind,
                  text:'10'
                ),
                InfoWidget(
                  icon: FontAwesomeIcons.cloud,
                  text:'10'
                ),
                InfoWidget(
                  icon: FontAwesomeIcons.snowflake,
                  text:'10'
                ),
                SizedBox(width: MediaQuery.of(context).size.width/8,),

              ],
            ),
            const SizedBox(height: 30,),
            Expanded(child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                ForeCastTileWidget(temp: '28°C', time: '15:00'),
                ForeCastTileWidget(temp: '28°C', time: '15:00'),
                ForeCastTileWidget(temp: '28°C', time: '15:00'),
                ForeCastTileWidget(temp: '28°C', time: '15:00'),
                ForeCastTileWidget(temp: '28°C', time: '15:00'),
                ForeCastTileWidget(temp: '28°C', time: '15:00'),
                ForeCastTileWidget(temp: '28°C', time: '15:00'),
                ForeCastTileWidget(temp: '28°C', time: '15:00'),
                ForeCastTileWidget(temp: '28°C', time: '15:00'),

              ],
            ))
          ]
        ),
      ),
    ),
  );
}
}
