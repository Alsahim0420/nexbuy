/// Modelo de datos inmutable para representar una Categoría de la API Fake Store
class CategoryModel {
  final String name;

  const CategoryModel({required this.name});

  /// Factory constructor para crear un CategoryModel desde un String
  factory CategoryModel.fromString(String category) {
    return CategoryModel(name: category);
  }

  /// Factory constructor para crear un CategoryModel desde JSON
  factory CategoryModel.fromJson(dynamic json) {
    return CategoryModel(name: json as String);
  }

  /// Convierte el modelo a String
  String toJson() => name;

  @override
  String toString() => 'CategoryModel(name: $name)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CategoryModel && runtimeType == other.runtimeType && name == other.name;

  @override
  int get hashCode => name.hashCode;
}
