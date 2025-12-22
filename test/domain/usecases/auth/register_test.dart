import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/auth/register.dart';
import 'package:nexbuy/domain/repositories/auth_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import '../../../helpers/test_helpers.dart';

import 'register_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late Register useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = Register(mockRepository);
  });

  const tName = 'Test User';
  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  final tUser = getTestUser();

  test('debe retornar un User cuando el registro es exitoso', () async {
    // arrange
    when(
      mockRepository.register(tName, tEmail, tPassword),
    ).thenAnswer((_) async => Right(tUser));

    // act
    final result = await useCase(
      RegisterParams(name: tName, email: tEmail, password: tPassword),
    );

    // assert
    expect(result, Right(tUser));
    verify(mockRepository.register(tName, tEmail, tPassword));
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando el registro falla', () async {
    // arrange
    const tFailure = ValidationFailure('El email ya está registrado');
    when(
      mockRepository.register(tName, tEmail, tPassword),
    ).thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase(
      RegisterParams(name: tName, email: tEmail, password: tPassword),
    );

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.register(tName, tEmail, tPassword));
    verifyNoMoreInteractions(mockRepository);
  });
}
