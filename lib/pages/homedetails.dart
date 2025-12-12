import 'package:flutter/material.dart';
import 'package:flutter_app/utiles/catlog.dart';
import 'package:flutter_app/widgets/addtocart.dart';
import 'package:velocity_x/velocity_x.dart';
// import 'package:velocity_x/velocity_x.dart';

class HomeDetails extends StatelessWidget {
  final Items catlog;
  const HomeDetails({super.key, required this.catlog});

  @override
  Widget build(BuildContext context,) {
    return Scaffold(
      appBar: AppBar(
      ),
      body: SafeArea(
        child: Column(
          children: [
                  Expanded(
                    child: Hero(
                      tag: catlog.id.toString(),
                      child:(Image.network(catlog.image, fit: BoxFit.fitWidth,))),
                  ),
                  Expanded(child: VxArc(
                    height: 20,
                    arcType: VxArcType.convey,
                    edge: VxEdge.top,
                    // ignore: avoid_unnecessary_containers
                    child: Container(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children:[
                        catlog.name.text.bold.xl3.make(),
                        15.heightBox,
                        // catlog.desc.text.lg.make(),
                        catlog.details.text.make().expand(),
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                          "\$${catlog.price}".text.bold.xl2.make(),
                          AddtoCart(catlog: catlog),
                          ],
                          ),
                        )
                        ],
                      ),
                    ),
                  )))
          ],
        )
      ),
    );
  }
}