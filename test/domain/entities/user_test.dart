import 'package:flutter_test/flutter_test.dart';
import 'package:nexbuy/domain/entities/user.dart';

void main() {
  group('User', () {
    final tUser = User(
      id: '1',
      email: 'test@example.com',
      name: 'Test User',
      createdAt: DateTime(2024, 1, 1),
    );

    test('debe ser una subclase de Equatable', () {
      expect(tUser, isA<User>());
    });

    test('debe retornar las props correctas', () {
      expect(tUser.props, [
        tUser.id,
        tUser.email,
        tUser.name,
        tUser.createdAt,
      ]);
    });

    test('debe ser igual cuando las propiedades son iguales', () {
      final tUser2 = User(
        id: '1',
        email: 'test@example.com',
        name: 'Test User',
        createdAt: DateTime(2024, 1, 1),
      );

      expect(tUser, equals(tUser2));
    });

    test('no debe ser igual cuando las propiedades son diferentes', () {
      final tUser2 = User(
        id: '2',
        email: 'test@example.com',
        name: 'Test User',
        createdAt: DateTime(2024, 1, 1),
      );

      expect(tUser, isNot(equals(tUser2)));
    });
  });
}

