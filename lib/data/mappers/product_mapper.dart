import '../models/product_model.dart';

class ProductMapper {
  /// Convierte [Map<String, dynamic>] a ProductModel
  static ProductModel fromJson(Map<String, dynamic> json) {
    return ProductModel.fromJson(json);
  }
}
