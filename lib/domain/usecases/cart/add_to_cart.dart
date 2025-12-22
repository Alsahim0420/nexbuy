import '../../entities/cart_item.dart';
import '../../repositories/cart_repository.dart';
import '../../../core/usecase/usecase.dart';
import '../../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

class AddToCartParams {
  final CartItem item;

  AddToCartParams(this.item);
}

class AddToCart implements UseCaseSync<void, AddToCartParams> {
  final CartRepository repository;

  AddToCart(this.repository);

  @override
  Either<Failure, void> call(AddToCartParams params) {
    return repository.addToCart(params.item);
  }
}

