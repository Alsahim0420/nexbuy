import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/auth/logout.dart';
import 'package:nexbuy/domain/repositories/auth_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import 'package:nexbuy/core/usecase/usecase.dart';

import 'logout_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late Logout useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = Logout(mockRepository);
  });

  test('debe retornar void cuando el logout es exitoso', () async {
    // arrange
    when(mockRepository.logout()).thenAnswer((_) async => const Right(null));

    // act
    final result = await useCase(const NoParams());

    // assert
    expect(result, const Right(null));
    verify(mockRepository.logout());
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando el logout falla', () async {
    // arrange
    const tFailure = ServerFailure('Error al cerrar sesión');
    when(mockRepository.logout()).thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase(const NoParams());

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.logout());
    verifyNoMoreInteractions(mockRepository);
  });
}
