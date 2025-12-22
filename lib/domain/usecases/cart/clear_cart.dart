import '../../repositories/cart_repository.dart';
import '../../../core/usecase/usecase.dart';
import '../../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

class ClearCart implements UseCaseSync<void, NoParams> {
  final CartRepository repository;

  ClearCart(this.repository);

  @override
  Either<Failure, void> call(NoParams params) {
    return repository.clearCart();
  }
}

