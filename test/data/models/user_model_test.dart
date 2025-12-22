import 'package:flutter_test/flutter_test.dart';
import 'package:nexbuy/data/models/user_model.dart';
import 'package:nexbuy/domain/entities/user.dart';

void main() {
  group('UserModel', () {
    final tUserModel = UserModel(
      id: '1',
      email: 'test@example.com',
      name: 'Test User',
      createdAt: DateTime(2024, 1, 1),
    );

    test('debe ser una subclase de User', () {
      expect(tUserModel, isA<User>());
    });

    test('fromJson debe crear un UserModel desde JSON', () {
      // arrange
      final json = {
        'id': '1',
        'email': 'test@example.com',
        'name': 'Test User',
        'createdAt': '2024-01-01T00:00:00.000Z',
      };

      // act
      final result = UserModel.fromJson(json);

      // assert
      expect(result.id, '1');
      expect(result.email, 'test@example.com');
      expect(result.name, 'Test User');
      // DateTime.parse con 'Z' crea un DateTime en UTC
      expect(result.createdAt, DateTime.utc(2024, 1, 1));
    });

    test('toJson debe convertir un UserModel a JSON', () {
      // act
      final result = tUserModel.toJson();

      // assert
      expect(result['id'], '1');
      expect(result['email'], 'test@example.com');
      expect(result['name'], 'Test User');
      expect(result['createdAt'], '2024-01-01T00:00:00.000');
    });

    test('copyWith debe crear una nueva instancia con valores actualizados', () {
      // act
      final result = tUserModel.copyWith(
        name: 'Updated Name',
        email: 'updated@example.com',
      );

      // assert
      expect(result.id, tUserModel.id);
      expect(result.name, 'Updated Name');
      expect(result.email, 'updated@example.com');
      expect(result.createdAt, tUserModel.createdAt);
    });

    test('copyWith debe mantener valores originales cuando no se proporcionan', () {
      // act
      final result = tUserModel.copyWith();

      // assert
      expect(result, equals(tUserModel));
    });
  });
}

