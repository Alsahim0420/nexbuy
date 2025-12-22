import '../../repositories/cart_repository.dart';
import '../../../core/usecase/usecase.dart';
import '../../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

class UpdateCartItemParams {
  final int productId;
  final int quantity;

  UpdateCartItemParams({
    required this.productId,
    required this.quantity,
  });
}

class UpdateCartItem implements UseCaseSync<void, UpdateCartItemParams> {
  final CartRepository repository;

  UpdateCartItem(this.repository);

  @override
  Either<Failure, void> call(UpdateCartItemParams params) {
    return repository.updateQuantity(params.productId, params.quantity);
  }
}

