import '../../entities/cart_item.dart';
import '../../repositories/cart_repository.dart';
import '../../../core/usecase/usecase.dart';
import '../../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

class GetCartItems implements UseCaseSync<List<CartItem>, NoParams> {
  final CartRepository repository;

  GetCartItems(this.repository);

  @override
  Either<Failure, List<CartItem>> call(NoParams params) {
    return repository.getCartItems();
  }
}

