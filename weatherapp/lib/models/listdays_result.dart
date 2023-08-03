
import 'package:flutter/material.dart';
import 'package:weatherapp/models/weather_data_daily.dart';

class ListData{
  List<ListDays>? list;

  

  ListData({this.list});

  ListData.fromJson(Map<String, dynamic> json)
  {
    if(json['list'] != null){
      list = <ListDays>[];
      json['list'].forEach((v){
        list!.add(ListDays.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson(){
    var data = <String, dynamic>{};

    if(list != null){
      data['list'] = list!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class ListDays{
  int? dt;
  Main? main;
  List<Weather>? weather;

  ListDays({this.dt, this.main, this.weather});

  ListDays.fromJson(Map<String, dynamic> json)
  {
    dt = json['dt'];
    main = json['main'] != null ? Main.fromJson(json['main']) : null;
    if (json['weather'] != null) {
      weather = <Weather>[];
      json['weather'].forEach((v) {
        weather!.add(Weather.fromJson(v));
      });
    }
  }

  get dtTxt => null;

  Map<String, dynamic> toJson(){
    var data = <String, dynamic>{};

    if(main != null){
      data['list'] = main!.toJson();
    }
    if (weather != null) {
      data['weather'] = weather!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}
