import '../../repositories/cart_repository.dart';
import '../../../core/usecase/usecase.dart';
import '../../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

class GetCartTotal implements UseCaseSync<double, NoParams> {
  final CartRepository repository;

  GetCartTotal(this.repository);

  @override
  Either<Failure, double> call(NoParams params) {
    return repository.getTotal();
  }
}

