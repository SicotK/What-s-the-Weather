import 'package:flutter/material.dart';

class WeatherTitleWidget extends StatelessWidget{
  BuildContext? context;
  String? title;
  double? titleFontSize;
  String? subTitle;
  String? temps;

  WeatherTitleWidget(
    {super.key, this.context, this.title, this.titleFontSize, this.subTitle, this.temps});

  @override
  Widget build(BuildContext context){
    return Column(
      children: [
        Center(
          child: Text(
            title ?? '',
            style: TextStyle(
              fontSize: titleFontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),),
        ),
        SizedBox(height: MediaQuery.of(context).size.height/100,),
        Center(
            child: Text(
            subTitle ?? '',
            style: const TextStyle(
              fontSize: 14.0,
              color: Colors.white )),
        ),
        Center(
            child: Text(
            temps ?? '',
            style: const TextStyle(
              fontSize: 14.0,
              color: Colors.white )),
        )
      ],
    );
  }
}