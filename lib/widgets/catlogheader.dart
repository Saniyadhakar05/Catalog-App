import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class Catlogheader extends StatelessWidget {
  const Catlogheader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
        crossAxisAlignment:CrossAxisAlignment.start ,
        children: [
        "Catalog App".text.xl5.make(),
        "Trending Products".text.xl.make()
         ],);
  }
}