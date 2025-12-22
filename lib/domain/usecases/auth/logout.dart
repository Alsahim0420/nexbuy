import '../../repositories/auth_repository.dart';
import '../../../core/usecase/usecase.dart';
import '../../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

class Logout implements UseCase<void, NoParams> {
  final AuthRepository repository;

  Logout(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.logout();
  }
}

