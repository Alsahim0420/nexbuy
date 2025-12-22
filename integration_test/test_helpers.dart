import 'package:nexbuy/core/injection/injection_container.dart' as di;
import 'package:nexbuy/presentation/bloc/product/product_bloc.dart';

/// Helper para resetear el estado de la aplicación entre tests
Future<void> resetAppState() async {
  // Resetear GetIt para evitar conflictos entre tests
  if (di.sl.isRegistered<ProductBloc>()) {
    await di.reset();
  }
}

