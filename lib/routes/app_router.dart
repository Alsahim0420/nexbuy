import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../pages/home_page.dart';
import '../pages/login_page.dart';
import '../pages/register_page.dart';
import '../pages/catalog_page.dart';
import '../pages/product_detail_page.dart';
import '../pages/search_page.dart';
import '../pages/cart_page.dart';
import '../pages/support_page.dart';
import '../presentation/bloc/auth/auth_bloc.dart';
import '../presentation/bloc/auth/auth_state.dart';

class AppRouter {
  static GoRouter getRouter() {
    return GoRouter(
      initialLocation: '/home',
      redirect: (context, state) {
        final authState = context.read<AuthBloc>().state;
        final isAuthenticated = authState is Authenticated;
        final isGoingToAuth =
            state.matchedLocation == '/login' ||
            state.matchedLocation == '/register';

        // Si no está autenticado
        if (!isAuthenticated) {
          // Si está intentando ir a una ruta protegida, redirigir a login
          if (state.matchedLocation == '/cart' ||
              state.matchedLocation.startsWith('/profile')) {
            return '/login';
          }

          // Si está intentando ir al home, redirigir a login
          if (state.matchedLocation == '/home') {
            return '/login';
          }
        } else {
          // Si está autenticado y va a login/register, redirigir al home
          if (isGoingToAuth) {
            return '/home';
          }
        }

        return null;
      },
      routes: [
        GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/login',
          name: 'login',
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          path: '/register',
          name: 'register',
          builder: (context, state) => const RegisterPage(),
        ),
        GoRoute(
          path: '/catalog',
          name: 'catalog',
          builder: (context, state) => const CatalogPage(),
        ),
        GoRoute(
          path: '/product/:id',
          name: 'product-detail',
          builder: (context, state) {
            final id = int.parse(state.pathParameters['id']!);
            return ProductDetailPage(productId: id);
          },
        ),
        GoRoute(
          path: '/search',
          name: 'search',
          builder: (context, state) => const SearchPage(),
        ),
        GoRoute(
          path: '/cart',
          name: 'cart',
          builder: (context, state) => const CartPage(),
        ),
        GoRoute(
          path: '/support',
          name: 'support',
          builder: (context, state) => const SupportPage(),
        ),
      ],
    );
  }
}
