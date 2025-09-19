
import 'package:flutter/material.dart';

class Apptheme{

  static final ThemeData Lightmode = ThemeData(

    scaffoldBackgroundColor: Color(0xff78a5a1),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true,
      elevation: 0,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(
        fontSize: 22,
          fontWeight: FontWeight.bold
      ),
        bodyMedium: TextStyle(
            fontSize: 24,
            color: Color(0xff303030)
            ,fontWeight: FontWeight.bold
        ),
        bodySmall: TextStyle(
            fontSize: 16,
            color: Color(0xff303030)
            ,fontWeight: FontWeight.bold
        )
    )

  );
}