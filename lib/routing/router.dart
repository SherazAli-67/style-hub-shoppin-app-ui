import 'package:go_router/go_router.dart';
import 'package:style_hub/presentation/screens/cart_screen.dart';
import 'package:style_hub/presentation/screens/home_screen.dart';
import 'package:style_hub/presentation/screens/like_screen.dart';
import 'package:style_hub/presentation/screens/menu_screen.dart';
import 'package:style_hub/presentation/screens/product_detail_screen.dart';
import 'package:style_hub/presentation/screens/welcome_screen.dart';
import 'package:style_hub/presentation/widgets/bottom_nav_shell.dart';

GoRouter router = GoRouter(
  initialLocation: NamedRoutes.welcome.routeName,
  routes: [
    GoRoute(
      path: NamedRoutes.welcome.routeName,
      builder: (ctx, state) => const WelcomeScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (ctx, state, navigationShell) => BottomNavShell(navigationShell: navigationShell,),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.home.routeName,
              builder: (ctx, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.menu.routeName,
              builder: (ctx, state) => const MenuScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.cart.routeName,
              builder: (ctx, state) => const CartScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.like.routeName,
              builder: (ctx, state) => const LikeScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '${NamedRoutes.productDetail.routeName}/:id',
      builder: (ctx, state) => ProductDetailScreen(productId: state.pathParameters['id']!,),
    ),
  ],
);

enum NamedRoutes {
  welcome('/welcome'),
  home('/home'),
  menu('/menu'),
  cart('/cart'),
  like('/like'),
  productDetail('/product');

  final String routeName;
  const NamedRoutes(this.routeName);
}
