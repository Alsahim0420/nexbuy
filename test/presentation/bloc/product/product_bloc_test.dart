import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:nexbuy/presentation/bloc/product/product_bloc.dart';
import 'package:nexbuy/presentation/bloc/product/product_event.dart';
import 'package:nexbuy/presentation/bloc/product/product_state.dart';
import 'package:nexbuy/domain/usecases/product/get_all_products.dart';
import 'package:nexbuy/domain/usecases/product/get_product_by_id.dart';
import 'package:nexbuy/domain/usecases/product/get_categories.dart';
import 'package:nexbuy/domain/usecases/product/get_products_by_category.dart';
import 'package:nexbuy/domain/usecases/product/search_products.dart' as search_products;
import 'package:nexbuy/domain/usecases/product/get_featured_products.dart';
import 'package:nexbuy/core/error/failures.dart';
import '../../../helpers/test_helpers.dart';

import 'product_bloc_test.mocks.dart';

@GenerateMocks([
  GetAllProducts,
  GetProductById,
  GetCategories,
  GetProductsByCategory,
  search_products.SearchProducts,
  GetFeaturedProducts,
])
void main() {
  late ProductBloc productBloc;
  late MockGetAllProducts mockGetAllProducts;
  late MockGetProductById mockGetProductById;
  late MockGetCategories mockGetCategories;
  late MockGetProductsByCategory mockGetProductsByCategory;
  late MockSearchProducts mockSearchProducts;
  late MockGetFeaturedProducts mockGetFeaturedProducts;

  setUp(() {
    mockGetAllProducts = MockGetAllProducts();
    mockGetProductById = MockGetProductById();
    mockGetCategories = MockGetCategories();
    mockGetProductsByCategory = MockGetProductsByCategory();
    mockSearchProducts = MockSearchProducts();
    mockGetFeaturedProducts = MockGetFeaturedProducts();
    productBloc = ProductBloc(
      getAllProducts: mockGetAllProducts,
      getProductById: mockGetProductById,
      getCategories: mockGetCategories,
      getProductsByCategory: mockGetProductsByCategory,
      searchProducts: mockSearchProducts,
      getFeaturedProducts: mockGetFeaturedProducts,
    );
  });

  tearDown(() {
    productBloc.close();
  });

  test('el estado inicial debe ser ProductInitial', () {
    expect(productBloc.state, equals(ProductInitial()));
  });

  group('LoadProducts', () {
    final tProducts = getTestProducts();
    final tCategories = getTestCategories();

    blocTest<ProductBloc, ProductState>(
      'debe emitir [ProductLoading, ProductLoaded] cuando es exitoso',
      build: () {
        when(mockGetAllProducts(any))
            .thenAnswer((_) async => Right(tProducts));
        when(mockGetCategories(any))
            .thenAnswer((_) async => Right(tCategories));
        return productBloc;
      },
      act: (bloc) => bloc.add(const LoadProducts()),
      expect: () => [
        ProductLoading(),
        ProductLoaded(products: tProducts, categories: tCategories),
      ],
    );

    blocTest<ProductBloc, ProductState>(
      'debe emitir [ProductLoading, ProductError] cuando falla',
      build: () {
        when(mockGetAllProducts(any))
            .thenAnswer((_) async => const Left(ServerFailure('Error')));
        return productBloc;
      },
      act: (bloc) => bloc.add(const LoadProducts()),
      expect: () => [
        ProductLoading(),
        const ProductError('Error'),
      ],
    );
  });

  group('LoadProductById', () {
    const tProductId = 1;
    final tProduct = getTestProduct();

    blocTest<ProductBloc, ProductState>(
      'debe emitir [ProductLoading, ProductDetailLoaded] cuando es exitoso',
      build: () {
        when(mockGetProductById(any))
            .thenAnswer((_) async => Right(tProduct));
        return productBloc;
      },
      act: (bloc) => bloc.add(LoadProductById(tProductId)),
      expect: () => [
        ProductLoading(),
        ProductDetailLoaded(tProduct),
      ],
    );

    blocTest<ProductBloc, ProductState>(
      'debe emitir [ProductLoading, ProductError] cuando falla',
      build: () {
        when(mockGetProductById(any))
            .thenAnswer((_) async => const Left(ServerFailure('Error')));
        return productBloc;
      },
      act: (bloc) => bloc.add(LoadProductById(tProductId)),
      expect: () => [
        ProductLoading(),
        const ProductError('Error'),
      ],
    );
  });

  group('FilterByCategory', () {
    const tCategory = 'electronics';
    final tProducts = getTestProducts();
    final tCategories = getTestCategories();

    blocTest<ProductBloc, ProductState>(
      'debe emitir ProductLoaded con productos filtrados cuando se proporciona una categoría',
      build: () {
        when(mockGetProductsByCategory(any))
            .thenAnswer((_) async => Right(tProducts));
        return productBloc;
      },
      seed: () => ProductLoaded(products: tProducts, categories: tCategories),
      act: (bloc) => bloc.add(FilterByCategory(tCategory)),
      expect: () => [
        ProductLoaded(
          products: tProducts,
          categories: tCategories,
          selectedCategory: tCategory,
        ),
      ],
    );

  });

  group('SearchProducts', () {
    const tQuery = 'test';
    final tProducts = getTestProducts();
    final tCategories = getTestCategories();

    blocTest<ProductBloc, ProductState>(
      'debe emitir [ProductLoading, ProductLoaded] cuando la búsqueda es exitosa',
      build: () {
        when(mockSearchProducts(any))
            .thenAnswer((_) async => Right(tProducts));
        when(mockGetCategories(any))
            .thenAnswer((_) async => Right(tCategories));
        return productBloc;
      },
      act: (bloc) => bloc.add(SearchProducts(tQuery)),
      expect: () => [
        ProductLoading(),
        ProductLoaded(products: tProducts, categories: tCategories),
      ],
    );

  });

}

