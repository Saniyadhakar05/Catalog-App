import 'package:flutter_app/core/store.dart';
import 'package:flutter_app/utiles/catlog.dart';
import 'package:velocity_x/velocity_x.dart';

class CartModel {
  late Catlog _catlog;
  final List<int> itemsId = [];
  Catlog get catlog => _catlog;
  // ignore: avoid_types_as_parameter_names, non_constant_identifier_names
  set catlog(Catlog newCatlog){
   // ignore: unnecessary_null_comparison
   assert(newCatlog!=null);
   _catlog = newCatlog;
  }
  List<Items> get items => itemsId.map((id)=>_catlog.getById(id)).toList();
  num get totalprice => items.fold(0,(total,current)=>total+current.price);
}

class Addmutation extends VxMutation<MyStore>{
  final Items item;

  Addmutation(this.item);
  @override
  perform() {
    store!.cartModel.itemsId.add(item.id);
  }
}
class Removemutation extends VxMutation<MyStore>{
  final Items item;
  Removemutation(this.item);
  @override
  perform() {
    store!.cartModel.itemsId.remove(item.id);
  }
}
