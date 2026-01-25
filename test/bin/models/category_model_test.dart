import 'package:test/test.dart';
import '../../../bin/models/category_model.dart' as bin;

void main() {
  group('CategoryModel', () {
    test('debe crear un CategoryModel correctamente', () {
      final category = bin.CategoryModel(name: 'electronics');
      expect(category.name, 'electronics');
    });

    test('debe crear un CategoryModel desde String', () {
      final category = bin.CategoryModel.fromString('electronics');
      expect(category.name, 'electronics');
    });

    test('debe crear un CategoryModel desde JSON', () {
      final category = bin.CategoryModel.fromJson('electronics');
      expect(category.name, 'electronics');
    });

    test('debe convertir un CategoryModel a String', () {
      final category = bin.CategoryModel(name: 'electronics');
      expect(category.toJson(), 'electronics');
    });

    test('debe implementar equals correctamente', () {
      final category1 = bin.CategoryModel(name: 'electronics');
      final category2 = bin.CategoryModel(name: 'electronics');
      final category3 = bin.CategoryModel(name: 'clothing');

      expect(category1 == category2, isTrue);
      expect(category1 == category3, isFalse);
    });

    test('debe implementar hashCode correctamente', () {
      final category1 = bin.CategoryModel(name: 'electronics');
      final category2 = bin.CategoryModel(name: 'electronics');

      expect(category1.hashCode, category2.hashCode);
    });

    test('toString debe retornar el formato correcto', () {
      final category = bin.CategoryModel(name: 'electronics');
      expect(category.toString(), 'CategoryModel(name: electronics)');
    });
  });
}
