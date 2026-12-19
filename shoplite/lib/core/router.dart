// Лаборатори 6 — Даалгавар F2. /account зам, Firebase-ээр нэвтэрсэн ч redirect нээлттэй.
// (Лаб 5-ын router.dart дээр cloud параметр нэмсэн.)

import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/cloud_auth_provider.dart';
import '../screens/account_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/catalog_screen.dart';
import '../screens/checkout_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../screens/home_shell.dart';
import '../screens/login_screen.dart';
import '../screens/orders_screen.dart';
import '../screens/product_detail_screen.dart';
import '../screens/profile_screen.dart';

/// Нэвтрээгүй хэрэглэгч орж болохгүй замууд.
const protectedPaths = {'/checkout', '/orders'};

/// Аппын бүх зам.
///
///   /               Нүүр      ┐
///   /catalog        Каталог   │ StatefulShellRoute — NavigationBar-тай
///   /cart           Сагс      │
///   /profile        Профайл   ┘
///   /product/:id    Дэлгэрэнгүй
///   /favorites      Дуртай бараа
///   /login          Нэвтрэх (?from=/буцах/зам)
///   /account        Үүлэн бүртгэл (Firebase)
///   /checkout       Захиалах          ┐ нэвтрээгүй бол
///   /orders         Захиалгын түүх    ┘ /login?from=... руу
///
/// [auth] (ShopLite) эсвэл [cloud] (Firebase) аль нэгээр нэвтэрсэн бол
/// хамгаалагдсан зам нээгдэнэ. Аль нь ч өөрчлөгдөхөд redirect дахин шалгана.
GoRouter createRouter({
  String initialLocation = '/',
  AuthProvider? auth,
  CloudAuthProvider? cloud,
}) {
  return GoRouter(
    initialLocation: initialLocation,
    // аль нэг нь өөрчлөгдсөн redirect дахин ажиллана
    refreshListenable: Listenable.merge([auth, cloud]),
    redirect: (context, state) {
      final shopLite = (auth ?? context.read<AuthProvider>()).isLoggedIn;
      final firebase =
          (cloud ?? context.read<CloudAuthProvider?>())?.isSignedIn ?? false;
      final loggedIn = shopLite || firebase;

      // Нэвтрээгүй бөгөөд хамгаалагдсан зам бол /login?from=... руу.
      final path = state.uri.path;
      if (!loggedIn && protectedPaths.contains(path)) {
        return Uri(path: '/login', queryParameters: {'from': path}).toString();
      }
      return null; // өөрчлөхгүй
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => HomeShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/catalog',
                builder: (context, state) => const CatalogScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/cart',
                builder: (context, state) => const CartScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/product/:id',
        builder: (context, state) => ProductDetailScreen(
          productId: int.tryParse(state.pathParameters['id'] ?? '') ?? -1,
        ),
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) =>
            LoginScreen(from: state.uri.queryParameters['from']),
      ),
      // F2. Firebase бүртгэлийн дэлгэц.
      GoRoute(
        path: '/account',
        builder: (context, state) => const AccountScreen(),
      ),
      GoRoute(
        path: '/checkout',
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: '/orders',
        builder: (context, state) => const OrdersScreen(),
      ),
    ],
  );
}
