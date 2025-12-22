import 'package:storely/storely.dart' as storely;
import '../models/product_model.dart';
import '../mappers/product_mapper.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getAllProducts();
  Future<ProductModel> getProductById(int id);
  Future<List<String>> getCategories();
  Future<List<ProductModel>> getProductsByCategory(String category);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final storely.StorelyClient client;

  ProductRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ProductModel>> getAllProducts() async {
    try {
      final response = await client.getProducts();
      return response.map((item) => ProductMapper.fromDynamic(item)).toList();
    } catch (e) {
      throw Exception('Error al obtener productos: $e');
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await client.getProduct(id);
      return ProductMapper.fromDynamic(response);
    } catch (e) {
      throw Exception('Error al obtener producto: $e');
    }
  }

  @override
  Future<List<String>> getCategories() async {
    try {
      final response = await client.getCategories();
      return List<String>.from(response);
    } catch (e) {
      throw Exception('Error al obtener categorías: $e');
    }
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final response = await client.getProductsByCategory(category);
      return response.map((item) => ProductMapper.fromDynamic(item)).toList();
    } catch (e) {
      throw Exception('Error al obtener productos por categoría: $e');
    }
  }
}
