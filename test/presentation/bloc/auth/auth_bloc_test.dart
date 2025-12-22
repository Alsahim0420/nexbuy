import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/presentation/bloc/auth/auth_bloc.dart';
import 'package:nexbuy/presentation/bloc/auth/auth_event.dart';
import 'package:nexbuy/presentation/bloc/auth/auth_state.dart';
import 'package:nexbuy/domain/usecases/auth/login.dart';
import 'package:nexbuy/domain/usecases/auth/register.dart';
import 'package:nexbuy/domain/usecases/auth/logout.dart';
import 'package:nexbuy/domain/usecases/auth/get_current_user.dart';
import 'package:nexbuy/core/error/failures.dart';
import '../../../helpers/test_helpers.dart';

import 'auth_bloc_test.mocks.dart';

@GenerateMocks([Login, Register, Logout, GetCurrentUser])
void main() {
  late AuthBloc authBloc;
  late MockLogin mockLogin;
  late MockRegister mockRegister;
  late MockLogout mockLogout;
  late MockGetCurrentUser mockGetCurrentUser;

  setUp(() {
    mockLogin = MockLogin();
    mockRegister = MockRegister();
    mockLogout = MockLogout();
    mockGetCurrentUser = MockGetCurrentUser();
    authBloc = AuthBloc(
      login: mockLogin,
      register: mockRegister,
      logout: mockLogout,
      getCurrentUser: mockGetCurrentUser,
    );
  });

  tearDown(() {
    authBloc.close();
  });

  test('el estado inicial debe ser AuthInitial', () {
    expect(authBloc.state, equals(AuthInitial()));
  });

  group('CheckAuthStatus', () {
    final tUser = getTestUser();

    blocTest<AuthBloc, AuthState>(
      'debe emitir Authenticated cuando hay un usuario',
      build: () {
        when(mockGetCurrentUser(any))
            .thenAnswer((_) async => Right(tUser));
        return authBloc;
      },
      act: (bloc) => bloc.add(const CheckAuthStatus()),
      expect: () => [Authenticated(tUser)],
    );

    blocTest<AuthBloc, AuthState>(
      'debe emitir Unauthenticated cuando no hay usuario',
      build: () {
        when(mockGetCurrentUser(any))
            .thenAnswer((_) async => const Right(null));
        return authBloc;
      },
      act: (bloc) => bloc.add(const CheckAuthStatus()),
      expect: () => [Unauthenticated()],
    );

    blocTest<AuthBloc, AuthState>(
      'debe emitir Unauthenticated cuando hay un error',
      build: () {
        when(mockGetCurrentUser(any))
            .thenAnswer((_) async => const Left(ServerFailure('Error')));
        return authBloc;
      },
      act: (bloc) => bloc.add(const CheckAuthStatus()),
      expect: () => [Unauthenticated()],
    );
  });

  group('LoginRequested', () {
    const tEmail = 'test@example.com';
    const tPassword = 'password123';
    final tUser = getTestUser();

    blocTest<AuthBloc, AuthState>(
      'debe emitir [AuthLoading, Authenticated] cuando el login es exitoso',
      build: () {
        when(mockLogin(any))
            .thenAnswer((_) async => Right(tUser));
        return authBloc;
      },
      act: (bloc) => bloc.add(const LoginRequested(
        email: tEmail,
        password: tPassword,
      )),
      expect: () => [
        AuthLoading(),
        Authenticated(tUser),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'debe emitir [AuthLoading, AuthError] cuando el login falla',
      build: () {
        when(mockLogin(any))
            .thenAnswer((_) async => const Left(ValidationFailure('Error')));
        return authBloc;
      },
      act: (bloc) => bloc.add(const LoginRequested(
        email: tEmail,
        password: tPassword,
      )),
      expect: () => [
        AuthLoading(),
        const AuthError('Error'),
      ],
    );
  });

  group('RegisterRequested', () {
    const tName = 'Test User';
    const tEmail = 'test@example.com';
    const tPassword = 'password123';
    final tUser = getTestUser();

    blocTest<AuthBloc, AuthState>(
      'debe emitir [AuthLoading, Authenticated] cuando el registro es exitoso',
      build: () {
        when(mockRegister(any))
            .thenAnswer((_) async => Right(tUser));
        return authBloc;
      },
      act: (bloc) => bloc.add(const RegisterRequested(
        name: tName,
        email: tEmail,
        password: tPassword,
      )),
      expect: () => [
        AuthLoading(),
        Authenticated(tUser),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'debe emitir [AuthLoading, AuthError] cuando el registro falla',
      build: () {
        when(mockRegister(any))
            .thenAnswer((_) async => const Left(ValidationFailure('Error')));
        return authBloc;
      },
      act: (bloc) => bloc.add(const RegisterRequested(
        name: tName,
        email: tEmail,
        password: tPassword,
      )),
      expect: () => [
        AuthLoading(),
        const AuthError('Error'),
      ],
    );
  });

  group('LogoutRequested', () {
    blocTest<AuthBloc, AuthState>(
      'debe emitir Unauthenticated cuando el logout es exitoso',
      build: () {
        when(mockLogout(any))
            .thenAnswer((_) async => const Right(null));
        return authBloc;
      },
      act: (bloc) => bloc.add(const LogoutRequested()),
      expect: () => [Unauthenticated()],
    );

    blocTest<AuthBloc, AuthState>(
      'debe emitir AuthError cuando el logout falla',
      build: () {
        when(mockLogout(any))
            .thenAnswer((_) async => const Left(ServerFailure('Error')));
        return authBloc;
      },
      act: (bloc) => bloc.add(const LogoutRequested()),
      expect: () => [const AuthError('Error')],
    );
  });
}

