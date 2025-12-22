import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/data/repositories/auth_repository_impl.dart';
import 'package:nexbuy/data/datasources/auth_local_data_source.dart';
import 'package:nexbuy/core/error/failures.dart';
import 'package:nexbuy/data/models/user_model.dart';
import '../../helpers/test_helpers.dart';

import 'auth_repository_impl_test.mocks.dart';

@GenerateMocks([AuthLocalDataSource])
void main() {
  late AuthRepositoryImpl repository;
  late MockAuthLocalDataSource mockLocalDataSource;

  setUp(() {
    mockLocalDataSource = MockAuthLocalDataSource();
    repository = AuthRepositoryImpl(localDataSource: mockLocalDataSource);
  });

  group('login', () {
    const tEmail = 'usuario@nexbuy.com';
    const tPassword = '123456';

    test('debe retornar un User cuando el login es exitoso', () async {
      // arrange
      when(mockLocalDataSource.cacheUser(any)).thenAnswer((_) async => {});

      // act
      final result = await repository.login(tEmail, tPassword);

      // assert
      expect(result.isRight(), true);
      result.fold((failure) => fail('no debería retornar un failure'), (user) {
        expect(user.email.toLowerCase(), tEmail.toLowerCase());
        verify(mockLocalDataSource.cacheUser(any)).called(1);
      });
    });

    test(
      'debe retornar ValidationFailure cuando el email está vacío',
      () async {
        // act
        final result = await repository.login('', tPassword);

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('debería retornar un failure'),
        );
      },
    );

    test(
      'debe retornar ValidationFailure cuando la contraseña está vacía',
      () async {
        // act
        final result = await repository.login(tEmail, '');

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('debería retornar un failure'),
        );
      },
    );

    test(
      'debe retornar ValidationFailure cuando el usuario no existe',
      () async {
        // act
        final result = await repository.login(
          'nonexistent@example.com',
          tPassword,
        );

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('debería retornar un failure'),
        );
      },
    );

    test(
      'debe retornar ValidationFailure cuando la contraseña es incorrecta',
      () async {
        // act
        final result = await repository.login(
          'usuario@nexbuy.com',
          'wrongpassword',
        );

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('debería retornar un failure'),
        );
      },
    );
  });

  group('register', () {
    const tName = 'New User';
    const tEmail = 'newuser@example.com';
    const tPassword = 'password123';

    test('debe retornar un User cuando el registro es exitoso', () async {
      // arrange
      when(mockLocalDataSource.cacheUser(any)).thenAnswer((_) async => {});

      // act
      final result = await repository.register(tName, tEmail, tPassword);

      // assert
      expect(result.isRight(), true);
      result.fold((failure) => fail('no debería retornar un failure'), (user) {
        expect(user.email.toLowerCase(), tEmail.toLowerCase());
        expect(user.name, tName);
        verify(mockLocalDataSource.cacheUser(any)).called(1);
      });
    });

    test(
      'debe retornar ValidationFailure cuando algún campo está vacío',
      () async {
        // act
        final result = await repository.register('', tEmail, tPassword);

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('debería retornar un failure'),
        );
      },
    );

    test(
      'debe retornar ValidationFailure cuando la contraseña es muy corta',
      () async {
        // act
        final result = await repository.register(tName, tEmail, '12345');

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('debería retornar un failure'),
        );
      },
    );

    test(
      'debe retornar ValidationFailure cuando el email ya está registrado',
      () async {
        // act
        final result = await repository.register(
          tName,
          'usuario@nexbuy.com',
          tPassword,
        );

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('debería retornar un failure'),
        );
      },
    );
  });

  group('logout', () {
    test('debe retornar void cuando el logout es exitoso', () async {
      // arrange
      when(mockLocalDataSource.clearCache()).thenAnswer((_) async => {});

      // act
      final result = await repository.logout();

      // assert
      expect(result.isRight(), true);
      verify(mockLocalDataSource.clearCache()).called(1);
    });

    test('debe retornar ServerFailure cuando ocurre un error', () async {
      // arrange
      when(mockLocalDataSource.clearCache()).thenThrow(Exception('Error'));

      // act
      final result = await repository.logout();

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });

  group('getCurrentUser', () {
    final tUser = getTestUser();

    test('debe retornar un User cuando hay un usuario en caché', () async {
      // arrange
      when(
        mockLocalDataSource.getCachedUser(),
      ).thenAnswer((_) async => tUser as UserModel);

      // act
      final result = await repository.getCurrentUser();

      // assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('no debería retornar un failure'),
        (user) => expect(user, equals(tUser)),
      );
      verify(mockLocalDataSource.getCachedUser()).called(1);
    });

    test('debe retornar null cuando no hay usuario en caché', () async {
      // arrange
      when(mockLocalDataSource.getCachedUser()).thenAnswer((_) async => null);

      // act
      final result = await repository.getCurrentUser();

      // assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('no debería retornar un failure'),
        (user) => expect(user, isNull),
      );
    });

    test('debe retornar ServerFailure cuando ocurre un error', () async {
      // arrange
      when(mockLocalDataSource.getCachedUser()).thenThrow(Exception('Error'));

      // act
      final result = await repository.getCurrentUser();

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('debería retornar un failure'),
      );
    });
  });
}
