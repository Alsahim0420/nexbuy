import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/auth/login.dart';
import 'package:nexbuy/domain/repositories/auth_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import '../../../helpers/test_helpers.dart';

import 'login_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late Login useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = Login(mockRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  final tUser = getTestUser();

  test('debe retornar un User cuando el login es exitoso', () async {
    // arrange
    when(
      mockRepository.login(tEmail, tPassword),
    ).thenAnswer((_) async => Right(tUser));

    // act
    final result = await useCase(
      LoginParams(email: tEmail, password: tPassword),
    );

    // assert
    expect(result, Right(tUser));
    verify(mockRepository.login(tEmail, tPassword));
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando el login falla', () async {
    // arrange
    const tFailure = ValidationFailure('Credenciales inválidas');
    when(
      mockRepository.login(tEmail, tPassword),
    ).thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase(
      LoginParams(email: tEmail, password: tPassword),
    );

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.login(tEmail, tPassword));
    verifyNoMoreInteractions(mockRepository);
  });
}
