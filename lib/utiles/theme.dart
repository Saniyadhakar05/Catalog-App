import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class MyTheme{
  // ignore: avoid_types_as_parameter_names, non_constant_identifier_names
  static ThemeData lightTheme(BuildContext,Context) => ThemeData(
    fontFamily: GoogleFonts.lato().fontFamily,
    primarySwatch: Colors.blueGrey,
    appBarTheme: AppBarTheme(
      // backgroundColor: const Color.fromARGB(255, 217, 220, 222),
      foregroundColor: const Color.fromARGB(255, 229, 224, 224),
      iconTheme: IconThemeData(color:const Color.fromARGB(255, 19, 18, 18)),  
      titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
      centerTitle: true,
    )
  );

}
