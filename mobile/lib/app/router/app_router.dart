import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/builder/presentation/builder_screen.dart';
import '../../features/catalog/presentation/product_detail_screen.dart';
import '../../features/catalog/presentation/search_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/recommendation/presentation/recommendation_screen.dart';
import '../../features/watchlist/presentation/watchlist_screen.dart';
import '../shell/app_shell.dart';
import 'routes.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.home, builder: (context, state) => const HomeScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.builder, builder: (context, state) => const BuilderScreen())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: Routes.recommend, builder: (context, state) => const RecommendationScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.watchlist, builder: (context, state) => const WatchlistScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.profile, builder: (context, state) => const ProfileScreen())],
          ),
        ],
      ),
      GoRoute(
        path: Routes.search,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => SearchScreen(initialCategory: state.uri.queryParameters['category']),
      ),
      GoRoute(
        path: Routes.productPattern,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => ProductDetailScreen(productId: state.pathParameters['id']!),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
