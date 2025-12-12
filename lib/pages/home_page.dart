import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_app/core/store.dart';
import 'package:flutter_app/pages/cart.dart';
import 'package:flutter_app/pages/cartpage.dart';
import 'package:flutter_app/utiles/catlog.dart';
import 'package:flutter_app/widgets/catlogheader.dart';
import 'package:flutter_app/widgets/listview.dart';
import 'dart:convert';
import 'package:velocity_x/velocity_x.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState(){
  super.initState();
  loadData();
  } 

  loadData() async {
  await Future.delayed(Duration(seconds: 2));
  final catlogJson =
  await rootBundle.loadString("assets/files/catlog.json");
  final decodeData = jsonDecode(catlogJson);
  var productsData = decodeData["products"];
  Catlog.items = List.from(productsData)
      .map<Items>((item) => Items.fromMap(item))
      .toList();
  setState(() {});
}
  @override
  Widget build(BuildContext context, ) {
    final CartModel cart= (VxState.store as MyStore).cartModel;
    return Scaffold(
      floatingActionButton: Builder( builder: (context) {
         VxState.watch(context, on: [Addmutation,Removemutation]);
        return FloatingActionButton(onPressed: (){
           Navigator.push(context,
          MaterialPageRoute(builder: (context) => Cartpage()));
        },
        child: Icon(CupertinoIcons.cart),
        ).badge(count: cart.itemsId.length, color: Vx.red600,size: 20,textStyle: TextStyle(color: Vx.white));
      },
      ),
      body: SafeArea(
        child:Container(
          padding: Vx.m16,
        child: Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children: [
        Catlogheader(),
        // ignore: unnecessary_null_comparison
        if(Catlog.items!=null && Catlog.items.isNotEmpty)
        Listview().expand()
        else 
          CircularProgressIndicator().centered().expand()
         ],) 
      )
      )
    );
  }
}

