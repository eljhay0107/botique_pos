import '../../features/products/domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.price,
    required super.stock,
    super.imageUrl,
    super.categoryId,
  });

  factory ProductModel.fromMap(Map<String, Object?> map) {
    return ProductModel(
      id: (map['id'] as String),
      name: (map['name'] as String),
      price: (map['price'] as num).toDouble(),
      stock: (map['stock'] as int),
      imageUrl: map['imageUrl'] as String?,
      categoryId: map['categoryId'] as String?,
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'price': price,
        'stock': stock,
        'imageUrl': imageUrl,
        'categoryId': categoryId,
      };
}
