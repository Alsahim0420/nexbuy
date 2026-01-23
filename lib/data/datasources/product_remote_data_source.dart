import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';
import '../mappers/product_mapper.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getAllProducts();
  Future<ProductModel> getProductById(int id);
  Future<List<String>> getCategories();
  Future<List<ProductModel>> getProductsByCategory(String category);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  static const String baseUrl = 'https://fakestoreapi.com';
  final http.Client client;

  ProductRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ProductModel>> getAllProducts() async {
    try {
      final uri = Uri.parse('$baseUrl/products');
      final response = await client.get(uri);
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList
            .map((item) => ProductMapper.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Error al obtener productos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error al obtener productos: $e');
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final uri = Uri.parse('$baseUrl/products/$id');
      final response = await client.get(uri);
      
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return ProductMapper.fromJson(jsonData);
      } else {
        throw Exception('Error al obtener producto: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error al obtener producto: $e');
    }
  }

  @override
  Future<List<String>> getCategories() async {
    try {
      final uri = Uri.parse('$baseUrl/products/categories');
      final response = await client.get(uri);
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return List<String>.from(jsonList);
      } else {
        throw Exception('Error al obtener categorías: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error al obtener categorías: $e');
    }
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final uri = Uri.parse('$baseUrl/products/category/$category');
      final response = await client.get(uri);
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList
            .map((item) => ProductMapper.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Error al obtener productos por categoría: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error al obtener productos por categoría: $e');
    }
  }
}
