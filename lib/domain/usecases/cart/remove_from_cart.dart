import '../../repositories/cart_repository.dart';
import '../../../core/usecase/usecase.dart';
import '../../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

class RemoveFromCartParams {
  final int productId;

  RemoveFromCartParams(this.productId);
}

class RemoveFromCart implements UseCaseSync<void, RemoveFromCartParams> {
  final CartRepository repository;

  RemoveFromCart(this.repository);

  @override
  Either<Failure, void> call(RemoveFromCartParams params) {
    return repository.removeFromCart(params.productId);
  }
}

