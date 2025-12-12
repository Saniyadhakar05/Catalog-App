import 'package:flutter/material.dart';
import 'package:flutter_app/utiles/catlog.dart';

class ItemsWidget extends StatelessWidget {
  final Items items;

  const ItemsWidget({ super.key, required this.items})
  // ignore: unnecessary_null_comparison
  :assert(items!=null);
  

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        // contentPadding: EdgeInsets.all(8.0),
        leading: Image.network(items.image),
        title: Text(items.name),
        subtitle: Text(items.desc),
        trailing: Text("\$${items.price.toString()}",
        style: TextStyle(fontWeight: FontWeight.bold,fontSize:20),),
      ),
    );
  }
}