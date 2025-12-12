// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:velocity_x/velocity_x.dart';

import 'package:flutter_app/pages/cart.dart';
import 'package:flutter_app/utiles/catlog.dart';

class MyStore extends VxStore {
late Catlog catlog;
late CartModel cartModel;

  MyStore() {
  catlog = Catlog();
  cartModel = CartModel();
  cartModel.catlog= catlog;
 }
}


