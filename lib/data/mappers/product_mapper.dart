import 'package:storely/storely.dart' as storely;
import '../models/product_model.dart';
import '../../domain/entities/product.dart';

class ProductMapper {
  /// Convierte ProductEntity de storely a ProductModel
  static ProductModel fromStorelyEntity(storely.ProductEntity entity) {
    final rating = entity.rating;
    return ProductModel(
      id: entity.id,
      title: entity.title,
      price: entity.price.toDouble(),
      description: entity.description,
      category: entity.category,
      image: entity.image,
      rating: ProductRating(rate: rating.rate.toDouble(), count: rating.count),
    );
  }

  /// Convierte [Map<String, dynamic>] a ProductModel
  static ProductModel fromJson(Map<String, dynamic> json) {
    return ProductModel.fromJson(json);
  }

  /// Convierte un item dinámico [puede ser ProductEntity o Map<String, dynamic>] a ProductModel
  static ProductModel fromDynamic(dynamic item) {
    if (item is Map<String, dynamic>) {
      return fromJson(item);
    } else if (item is storely.ProductEntity) {
      return fromStorelyEntity(item);
    } else {
      // Intentar convertir como Map genérico
      final map = item as Map;
      return fromJson(Map<String, dynamic>.from(map));
    }
  }
}
