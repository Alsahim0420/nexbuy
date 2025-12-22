import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/product.dart';
import '../../../domain/usecases/product/get_all_products.dart';
import '../../../domain/usecases/product/get_product_by_id.dart';
import '../../../domain/usecases/product/get_categories.dart';
import '../../../domain/usecases/product/get_products_by_category.dart';
import '../../../domain/usecases/product/search_products.dart'
    as search_products;
import '../../../domain/usecases/product/get_featured_products.dart';
import '../../../core/usecase/usecase.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetAllProducts getAllProducts;
  final GetProductById getProductById;
  final GetCategories getCategories;
  final GetProductsByCategory getProductsByCategory;
  final search_products.SearchProducts searchProducts;
  final GetFeaturedProducts getFeaturedProducts;

  ProductBloc({
    required this.getAllProducts,
    required this.getProductById,
    required this.getCategories,
    required this.getProductsByCategory,
    required this.searchProducts,
    required this.getFeaturedProducts,
  }) : super(ProductInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<LoadProductById>(_onLoadProductById);
    on<LoadCategories>(_onLoadCategories);
    on<FilterByCategory>(_onFilterByCategory);
    on<SearchProducts>(_onSearchProducts);
    on<LoadFeaturedProducts>(_onLoadFeaturedProducts);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());
    final result = await getAllProducts(const NoParams());

    late final List<Product> products;
    final productsExtracted = result.fold(
      (failure) {
        emit(ProductError(failure.message));
        return false;
      },
      (p) {
        products = p;
        return true;
      },
    );

    if (!productsExtracted) return;

    final categoriesResult = await getCategories(const NoParams());
    categoriesResult.fold(
      (failure) => emit(ProductError(failure.message)),
      (categories) =>
          emit(ProductLoaded(products: products, categories: categories)),
    );
  }

  Future<void> _onLoadProductById(
    LoadProductById event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());
    final result = await getProductById(GetProductByIdParams(event.id));
    result.fold(
      (failure) => emit(ProductError(failure.message)),
      (product) => emit(ProductDetailLoaded(product)),
    );
  }

  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<ProductState> emit,
  ) async {
    final result = await getCategories(const NoParams());
    result.fold((failure) => emit(ProductError(failure.message)), (categories) {
      if (state is ProductLoaded) {
        emit((state as ProductLoaded).copyWith(categories: categories));
      }
    });
  }

  Future<void> _onFilterByCategory(
    FilterByCategory event,
    Emitter<ProductState> emit,
  ) async {
    final currentState = state;
    if (event.category == null || event.category!.isEmpty) {
      final result = await getAllProducts(const NoParams());
      result.fold((failure) => emit(ProductError(failure.message)), (products) {
        if (currentState is ProductLoaded) {
          emit(
            currentState.copyWith(
              products: products,
              selectedCategory: null,
            ),
          );
        }
      });
    } else {
      final result = await getProductsByCategory(
        GetProductsByCategoryParams(event.category!),
      );
      result.fold((failure) => emit(ProductError(failure.message)), (products) {
        if (currentState is ProductLoaded) {
          emit(
            currentState.copyWith(
              products: products,
              selectedCategory: event.category,
            ),
          );
        }
      });
    }
  }

  Future<void> _onSearchProducts(
    SearchProducts event,
    Emitter<ProductState> emit,
  ) async {
    final currentState = state;
    if (event.query.isEmpty) {
      final result = await getAllProducts(const NoParams());
      result.fold((failure) => emit(ProductError(failure.message)), (products) {
        if (currentState is ProductLoaded) {
          emit(currentState.copyWith(products: products));
        }
      });
    } else {
      emit(ProductLoading());
      final result = await searchProducts(
        search_products.SearchProductsParams(event.query),
      );
      late final List<Product> products;
      final productsExtracted = result.fold(
        (failure) {
          emit(ProductError(failure.message));
          return false;
        },
        (p) {
          products = p;
          return true;
        },
      );

      if (!productsExtracted) return;

      if (state is ProductLoaded) {
        emit((state as ProductLoaded).copyWith(products: products));
      } else {
        final categoriesResult = await getCategories(const NoParams());
        categoriesResult.fold(
          (failure) => emit(ProductError(failure.message)),
          (categories) =>
              emit(ProductLoaded(products: products, categories: categories)),
        );
      }
    }
  }

  Future<void> _onLoadFeaturedProducts(
    LoadFeaturedProducts event,
    Emitter<ProductState> emit,
  ) async {
    // No emitir ProductLoading para no sobrescribir otros estados
    final result = await getFeaturedProducts(
      GetFeaturedProductsParams(limit: event.limit),
    );
    result.fold(
      (failure) => emit(ProductError(failure.message)),
      (products) => emit(FeaturedProductsLoaded(products)),
    );
  }
}
