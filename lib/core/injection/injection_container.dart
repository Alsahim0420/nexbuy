import 'package:get_it/get_it.dart';
import 'package:storely/storely.dart' as storely;
import '../../data/datasources/product_remote_data_source.dart';
import '../../data/datasources/auth_local_data_source.dart';
import '../../data/datasources/cart_local_data_source.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/usecases/product/get_all_products.dart';
import '../../domain/usecases/product/get_product_by_id.dart';
import '../../domain/usecases/product/get_categories.dart';
import '../../domain/usecases/product/get_products_by_category.dart';
import '../../domain/usecases/product/search_products.dart';
import '../../domain/usecases/product/get_featured_products.dart';
import '../../domain/usecases/auth/login.dart';
import '../../domain/usecases/auth/register.dart';
import '../../domain/usecases/auth/logout.dart';
import '../../domain/usecases/auth/get_current_user.dart';
import '../../domain/usecases/cart/add_to_cart.dart';
import '../../domain/usecases/cart/update_cart_item.dart';
import '../../domain/usecases/cart/remove_from_cart.dart';
import '../../domain/usecases/cart/get_cart_items.dart';
import '../../domain/usecases/cart/get_cart_total.dart';
import '../../domain/usecases/cart/clear_cart.dart';
import '../../presentation/bloc/product/product_bloc.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/cart/cart_bloc.dart';

final sl = GetIt.instance;

/// Resetea el contenedor de inyección de dependencias
/// Útil para tests de integración
Future<void> reset() async {
  if (sl.isRegistered<ProductBloc>()) {
    await sl.reset();
  }
}

Future<void> init() async {
  // Resetear si ya está inicializado (útil para tests)
  if (sl.isRegistered<ProductBloc>()) {
    await reset();
  }
  //! Features - Product
  // Bloc
  sl.registerFactory(
    () => ProductBloc(
      getAllProducts: sl(),
      getProductById: sl(),
      getCategories: sl(),
      getProductsByCategory: sl(),
      searchProducts: sl(),
      getFeaturedProducts: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllProducts(sl()));
  sl.registerLazySingleton(() => GetProductById(sl()));
  sl.registerLazySingleton(() => GetCategories(sl()));
  sl.registerLazySingleton(() => GetProductsByCategory(sl()));
  sl.registerLazySingleton(() => SearchProducts(sl()));
  sl.registerLazySingleton(() => GetFeaturedProducts(sl()));

  // Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(client: sl()),
  );

  //! Features - Auth
  // Bloc
  sl.registerFactory(
    () => AuthBloc(
      login: sl(),
      register: sl(),
      logout: sl(),
      getCurrentUser: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerLazySingleton(() => Register(sl()));
  sl.registerLazySingleton(() => Logout(sl()));
  sl.registerLazySingleton(() => GetCurrentUser(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );

  //! Features - Cart
  // Bloc
  sl.registerFactory(
    () => CartBloc(
      addToCart: sl(),
      updateCartItem: sl(),
      removeFromCart: sl(),
      getCartItems: sl(),
      getCartTotal: sl(),
      clearCart: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => AddToCart(sl()));
  sl.registerLazySingleton(() => UpdateCartItem(sl()));
  sl.registerLazySingleton(() => RemoveFromCart(sl()));
  sl.registerLazySingleton(() => GetCartItems(sl()));
  sl.registerLazySingleton(() => GetCartTotal(sl()));
  sl.registerLazySingleton(() => ClearCart(sl()));

  // Repository
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<CartLocalDataSource>(
    () => CartLocalDataSourceImpl(),
  );

  //! External
  sl.registerLazySingleton(() => storely.StorelyClient());
}
