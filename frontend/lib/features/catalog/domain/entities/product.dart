import 'package:dart_mappable/dart_mappable.dart';

part 'product.mapper.dart';

@MappableClass()
class Product with ProductMappable {
  final int id;
  final String code;
  final String name;
  final String category;
  final int quantity;
  final double price;
  final String location;

  Product({
    required this.id,
    required this.code,
    required this.name,
    required this.category,
    required this.quantity,
    required this.price,
    required this.location,
  });
}
