import 'package:flutter/material.dart';
import 'package:flutter_app/pages/homedetails.dart';
import 'package:flutter_app/utiles/catlog.dart';
import 'package:flutter_app/widgets/addtocart.dart';
import 'package:velocity_x/velocity_x.dart';
class Listview extends StatelessWidget {
  const Listview({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
     itemCount: Catlog.items.length,
     itemBuilder:(context,index) {
     final catlog = Catlog.items[index];
      return InkWell(
        onTap: () => Navigator.push(context,
        MaterialPageRoute(builder: (context) {
          return HomeDetails(catlog: catlog);
        })
        ),
       child:Catalogitems(catlog:catlog)
      );
      
     } 
     );
  }
}
class Catalogitems extends StatelessWidget {
  final Items catlog;
  // ignore: unnecessary_null_comparison
  const Catalogitems({super.key, required this.catlog }):assert(catlog!=null);

  @override
  Widget build(BuildContext context) {
    
    return VxBox(
      child:Row(
     children:[
      Hero(
        tag:catlog.id.toString(),
        child: Image.network(
          catlog.image
          ).box.rounded.p8.color(const Color.fromARGB(26, 192, 201, 205)).make().wh24(context).p16(),
      ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
             catlog.name.text.bold.xl.make(),
             catlog.desc.text.make(),
             10.heightBox,
             Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                "\$${catlog.price}".text.bold.lg.make(),
                AddtoCart(catlog: catlog,).pOnly(right: 10)
              ],
             )
            ],
          ),
        )
      ],)
    ).white.rounded.square(130).make().py8();
  }
}

