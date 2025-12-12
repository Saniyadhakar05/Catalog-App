import 'package:flutter/material.dart';
import 'package:flutter_app/core/store.dart';
import 'package:flutter_app/pages/cartpage.dart';
import 'package:flutter_app/pages/home_page.dart';
import 'package:flutter_app/pages/login_page.dart';
import 'package:flutter_app/utiles/routes.dart';
import 'package:flutter_app/utiles/theme.dart';
import 'package:velocity_x/velocity_x.dart';


void main() {
  runApp (VxState(store: MyStore(),child: MyApp()));
}

class MyApp extends StatelessWidget {
    const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: HomePage(),
        // themeMode: ThemeMode.light,
       themeMode:ThemeMode.light,
    theme:MyTheme.lightTheme(BuildContext,context),
    
      debugShowCheckedModeBanner: false,
      routes: {
        '/':(context)=>LoginPage(),
        Myroutes.homeroute:(context)=> HomePage(),
        Myroutes.cartpage:(context)=> Cartpage()
     
      },
      
    );
  }
}