import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/domain/usecases/auth/get_current_user.dart';
import 'package:nexbuy/domain/repositories/auth_repository.dart';
import 'package:nexbuy/core/error/failures.dart';
import 'package:nexbuy/core/usecase/usecase.dart';
import '../../../helpers/test_helpers.dart';

import 'get_current_user_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late GetCurrentUser useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = GetCurrentUser(mockRepository);
  });

  final tUser = getTestUser();

  test('debe retornar un User cuando hay un usuario autenticado', () async {
    // arrange
    when(mockRepository.getCurrentUser()).thenAnswer((_) async => Right(tUser));

    // act
    final result = await useCase(const NoParams());

    // assert
    expect(result, Right(tUser));
    verify(mockRepository.getCurrentUser());
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar null cuando no hay usuario autenticado', () async {
    // arrange
    when(
      mockRepository.getCurrentUser(),
    ).thenAnswer((_) async => const Right(null));

    // act
    final result = await useCase(const NoParams());

    // assert
    expect(result, const Right(null));
    verify(mockRepository.getCurrentUser());
    verifyNoMoreInteractions(mockRepository);
  });

  test('debe retornar un Failure cuando ocurre un error', () async {
    // arrange
    const tFailure = ServerFailure('Error al obtener usuario');
    when(
      mockRepository.getCurrentUser(),
    ).thenAnswer((_) async => const Left(tFailure));

    // act
    final result = await useCase(const NoParams());

    // assert
    expect(result, const Left(tFailure));
    verify(mockRepository.getCurrentUser());
    verifyNoMoreInteractions(mockRepository);
  });
}
