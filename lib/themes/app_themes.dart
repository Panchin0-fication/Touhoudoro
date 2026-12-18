import 'package:flutter/material.dart';
import 'package:touhoudoro/models/user_preferences.dart';

import 'app_theme_extension.dart';

class AppThemes {
  static final Map<MyThemes, ThemeData> themes = {
    MyThemes.suika: ThemeData(
      brightness: Brightness.dark,
      colorSchemeSeed: Colors.orange,
      extensions: const [
        AppThemeExtension(
          backgroundImage: 'assets/themes/__ibuki_suika_touhou_drawn_by_aoi_1013ss__700fd5d3731cc7cdf048a6cd2786718b.png',
          cardColor: Color(0xCC40251F),
          secondaryTextColor: Color(0xFFDA81E6),
          accentColor: Color(0xFFFFAB40),
        ),
      ],
    ),
    MyThemes.kaguya: ThemeData(
      brightness: Brightness.dark,
      colorSchemeSeed: Colors.purple,
      extensions: const [
        AppThemeExtension(
          backgroundImage: 'assets/themes/__houraisan_kaguya_touhou_drawn_by_ryoan_voyagehermitage__2045bfa5aea93fa73f125e7331407263.jpg',
          cardColor: Color(0xCC3B1F40),
          secondaryTextColor: Color.fromARGB(255, 241, 65, 103),
          accentColor: Color(0xFFFC40FF),
        ),
      ],
    ),
    MyThemes.marisa: ThemeData(
      brightness: Brightness.dark,
      colorSchemeSeed: Colors.yellow,
      extensions: const [
        AppThemeExtension(
          backgroundImage: 'assets/themes/__kirisame_marisa_touhou_drawn_by_gyoukomachi__fce89f48e47ed533e563ff448e4ea940.png',
          cardColor: Color(0xCC3F401F),
          secondaryTextColor: Color.fromARGB(255, 168, 115, 188),
          accentColor: Color(0xFFFFF240),
        ),
      ],
    ),
    MyThemes.reimu: ThemeData(
      brightness: Brightness.dark,
      colorSchemeSeed: Colors.red,
      extensions: const [
        AppThemeExtension(
          backgroundImage: 'assets/themes/__hakurei_reimu_touhou_drawn_by_kakera_comona_base__7d030b2ce250fcac000abcec33311b73.png',
          cardColor: Color(0xCC40251F),
          secondaryTextColor: Color(0xFFF1F1F1),
          accentColor: Color.fromARGB(255, 255, 89, 64),
        ),
      ],
    ),
    MyThemes.yuyuko: ThemeData(
      brightness: Brightness.dark,
      colorSchemeSeed: Colors.pink,
      extensions: const [
        AppThemeExtension(
          backgroundImage: 'assets/themes/saigyouji_yuyuko_touhou_drawn_by_410mh89afm32061__1f01bb3aa1a17c8efde3011bc455ac9f.jpg',
          cardColor: Color(0xCC401F36),
          secondaryTextColor: Color(0xFF71E3FF),
          accentColor: Color(0xFFFF40AC),
        ),
      ],
    ),
  };

  static ThemeData getTheme(MyThemes theme) {
    return themes[theme] ?? themes[MyThemes.suika]!;
  }
}
