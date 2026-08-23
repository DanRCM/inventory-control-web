import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inventory_pro/features/catalog/domain/entities/product.dart';
import 'package:inventory_pro/features/screens.dart';
import 'package:inventory_pro/features/shared/widgets/app_scaffold.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, child) {
        return AppScaffold(child);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/', builder: (_, _) => const DashboardScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/catalog',
              builder: (_, _) => const CatalogScreen(),
              routes: [
                GoRoute(
                  path: 'new',
                  builder: (_, _) => const ProductFormScreen(),
                ),
                GoRoute(
                  path: 'edit',
                  builder: (context, state) {
                    final product = state.extra as Product?;
                    return ProductFormScreen(product: product);
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/transactions',
              builder: (_, _) => const TransactionsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/kardex', builder: (_, _) => const KardexScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (_, _) => const Center(child: Text('Configuración')),
            ),
          ],
        ),
      ],
    ),
  ],
);
