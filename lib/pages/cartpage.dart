import 'package:flutter/material.dart';
import 'package:flutter_app/core/store.dart';
import 'package:flutter_app/pages/cart.dart';
import 'package:velocity_x/velocity_x.dart';
class Cartpage extends StatelessWidget {
  const Cartpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: "Cart".text.color(Colors.black).make(),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Cartlist().p12().expand(),
          Divider(),
          Carttotal(),
        ],
      ),
    );
  }
}
class Carttotal extends StatelessWidget {
  const Carttotal({super.key});

  @override
  Widget build(BuildContext context,) {
  final CartModel cart= (VxState.store as MyStore).cartModel;
    return SizedBox(
     height: 150,
     child: Padding(
       padding: const EdgeInsets.all(16.0),
       child: Row(
       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Builder(
            builder: (context) {
              VxState.watch(context, on: [Addmutation,Removemutation]);
              return "\$${cart.totalprice}".text.bold.xl3.make();
            }),
          ElevatedButton(onPressed: (){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: "Not Supported Yet".text.color(Vx.white).make(),));
          }, 
          style: ButtonStyle(backgroundColor:WidgetStateProperty.all(Colors.deepPurple[400]),foregroundColor:WidgetStateProperty.all(Colors.white )),
          child: "Buy".text.lg.bold.make()).w24(context)
        ],
       ),
     ),
    );
  }
}
class Cartlist extends StatelessWidget {
  final CartModel cart= (VxState.store as MyStore).cartModel;

  Cartlist({super.key});
  @override
  Widget build(BuildContext context) {
    VxState.watch(context, on: [Removemutation]);
    return cart.items.isEmpty?"Your Cart is Empty".text.xl3.makeCentered():ListView.builder(
      itemCount: cart.items.length,
      itemBuilder: (context,index) =>ListTile(
        trailing: IconButton(onPressed: (){
          Removemutation(cart.items[index]);
        }, icon: Icon(Icons.remove_circle_outline_outlined)),
      title: cart.items[index].name.text.make(),
      ));
  }
}

