import 'dart:convert';

class Catlog {
static List<Items> items = [];
// ignore: null_closures
 Items getById(int id) => items.firstWhere((element)=>element.id == id ,orElse: null );
 Items getByPosition(int pos) => items[pos];
}
class Items {
  final int id;
  final String name;
  final num price;
  final String desc;
  final String image;
  final String details;

  Items({
    required this.id,
    required this.name,
    required this.price,
    required this.desc,
    required this.image,
    required this.details
  });
  

  Items copyWith({
    int? id,
    String? name,
    num? price,
    String? desc,
    String? image,
    String? details
  }) {
    return Items(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      desc: desc ?? this.desc,
      image: image ?? this.image,
      details: details ?? this.details
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'price': price,
      'desc': desc,
      'image': image,
      'details': details 
    };
  }

  factory Items.fromMap(Map<String, dynamic> map) {
    return Items(
      id: map['id'] as int,
      name: map['name'] as String,
      price: map['price'] as num,
      desc: map['desc'] as String,
      image: map['image'] as String,
      details: map['details'] as String
    );
  }

  String toJson() => json.encode(toMap());

  factory Items.fromJson(String source) => Items.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Items(id: $id, name: $name, price: $price, desc: $desc, image: $image, details: $details)';
  }

  @override
  bool operator ==(covariant Items other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.name == name &&
      other.price == price &&
      other.desc == desc &&
      other.image == image &&
      other.details == details;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      name.hashCode ^
      price.hashCode ^
      desc.hashCode ^
      image.hashCode ^
      details.hashCode;
  }

  toList() {}
}



