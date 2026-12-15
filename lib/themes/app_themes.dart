import 'package:flutter/material.dart';
import 'package:touhoudoro/models/user_preferences.dart';

class AppThemes {
  static final Map<MyThemes, ThemeData> themes = {
    MyThemes.suika: ThemeData(colorSchemeSeed: Colors.orange),
    MyThemes.kaguya: ThemeData(colorSchemeSeed: Colors.purple),
    MyThemes.marisa: ThemeData(colorSchemeSeed: Colors.yellow),
    MyThemes.reimu: ThemeData(colorSchemeSeed: Colors.red),
    MyThemes.yuyuko: ThemeData(colorSchemeSeed: Colors.pink),
  };

  static ThemeData getTheme(MyThemes theme) {
    return themes[theme] ?? themes[MyThemes.suika]!;
  }
}
