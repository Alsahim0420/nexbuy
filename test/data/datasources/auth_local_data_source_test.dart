import 'package:test/test.dart';
import 'package:nexbuy/data/datasources/auth_local_data_source.dart';
import 'package:nexbuy/data/models/user_model.dart';

void main() {
  group('AuthLocalDataSourceImpl', () {
    late AuthLocalDataSourceImpl dataSource;

    setUp(() {
      dataSource = AuthLocalDataSourceImpl();
    });

    test('getCachedUser debe retornar null inicialmente', () async {
      final user = await dataSource.getCachedUser();
      expect(user, isNull);
    });

    test('cacheUser debe guardar un usuario', () async {
      final testUser = UserModel(
        id: '1',
        email: 'test@example.com',
        name: 'Test User',
        createdAt: DateTime(2024, 1, 1),
      );

      await dataSource.cacheUser(testUser);
      final cachedUser = await dataSource.getCachedUser();

      expect(cachedUser, isNotNull);
      expect(cachedUser?.id, '1');
      expect(cachedUser?.email, 'test@example.com');
    });

    test('clearCache debe eliminar el usuario guardado', () async {
      final testUser = UserModel(
        id: '1',
        email: 'test@example.com',
        name: 'Test User',
        createdAt: DateTime(2024, 1, 1),
      );

      await dataSource.cacheUser(testUser);
      await dataSource.clearCache();
      final cachedUser = await dataSource.getCachedUser();

      expect(cachedUser, isNull);
    });

    test('cacheUser debe sobrescribir usuario existente', () async {
      final user1 = UserModel(
        id: '1',
        email: 'test1@example.com',
        name: 'Test User 1',
        createdAt: DateTime(2024, 1, 1),
      );

      final user2 = UserModel(
        id: '2',
        email: 'test2@example.com',
        name: 'Test User 2',
        createdAt: DateTime(2024, 1, 2),
      );

      await dataSource.cacheUser(user1);
      await dataSource.cacheUser(user2);
      final cachedUser = await dataSource.getCachedUser();

      expect(cachedUser?.id, '2');
      expect(cachedUser?.email, 'test2@example.com');
    });
  });
}
