import '../../entities/product.dart';
import '../../repositories/product_repository.dart';
import '../../../core/usecase/usecase.dart';
import '../../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

class GetFeaturedProductsParams {
  final int limit;

  GetFeaturedProductsParams({this.limit = 6});
}

class GetFeaturedProducts implements UseCase<List<Product>, GetFeaturedProductsParams> {
  final ProductRepository repository;

  GetFeaturedProducts(this.repository);

  @override
  Future<Either<Failure, List<Product>>> call(GetFeaturedProductsParams params) async {
    return await repository.getFeaturedProducts(limit: params.limit);
  }
}

