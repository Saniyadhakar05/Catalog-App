// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import 'package:flutter_app/core/store.dart';
import 'package:flutter_app/pages/cart.dart';
import 'package:flutter_app/utiles/catlog.dart';

class AddtoCart extends StatelessWidget {
  final Items catlog;
  // ignore: prefer_const_constructors_in_immutables, use_super_parameters
  AddtoCart({
    Key? key,
    required this.catlog,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    VxState.watch(context, on: [Addmutation,Removemutation]);
    final CartModel cart= (VxState.store as MyStore).cartModel;
     // ignore: collection_methods_unrelated_type
     bool isInCart= cart.itemsId.contains(catlog.id);
    return ElevatedButton(onPressed: (){
      if(!isInCart){
     Addmutation(catlog);
    }},
    child:isInCart? Icon(Icons.done): Icon(CupertinoIcons.cart_badge_plus));
  }
}
