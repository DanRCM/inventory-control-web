import 'package:dart_mappable/dart_mappable.dart';

import '../../domain/entities/product.dart';

part 'product_model.mapper.dart';

@MappableClass()
class ProductModel with ProductModelMappable {
  final int id;

  @MappableField(key: 'codigo')
  final String code;

  @MappableField(key: 'nombre')
  final String name;

  @MappableField(key: 'categoria')
  final String category;

  @MappableField(key: 'stock_actual')
  final int stock;

  @MappableField(key: 'precio')
  final double price;

  @MappableField(key: 'ubicacion')
  final String location;

  ProductModel({
    required this.id,
    required this.code,
    required this.name,
    required this.category,
    required this.stock,
    required this.price,
    required this.location,
  });

  Product toEntity() {
    return Product(
      id: id,
      code: code,
      name: name,
      category: category,
      quantity: stock,
      price: price,
      location: location,
    );
  }

  static ProductModel fromEntity(Product product) {
    return ProductModel(
      id: product.id,
      code: product.code,
      name: product.name,
      category: product.category,
      stock: product.quantity,
      price: product.price,
      location: product.location,
    );
  }
}
