import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_pro/core/network/api_client.dart';
import 'package:inventory_pro/features/catalog/data/catalog_repository.dart';
import 'package:inventory_pro/features/catalog/presentation/blocs/blocs.dart';
import 'package:inventory_pro/features/dashboard/data/dashboard_repository.dart';
import 'package:inventory_pro/features/kardex/data/kardex_repository.dart';
import 'package:inventory_pro/features/kardex/presentation/blocs/blocs.dart';
import 'package:inventory_pro/features/shared/presentation/blocs/blocs.dart';
import 'package:inventory_pro/features/transactions/data/transactions_repository.dart';
import 'package:provider/provider.dart';

import 'app/app.dart';

void main() {
  final apiClient = ApiClient();

  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => apiClient),
        BlocProvider(create: (_) => AuthBloc()),
        RepositoryProvider(create: (_) => CatalogRepository(apiClient)),
        RepositoryProvider(create: (_) => KardexRepository(apiClient)),
        RepositoryProvider(create: (_) => DashboardRepository(apiClient)),
        RepositoryProvider(create: (_) => TransactionsRepository(apiClient)),
        BlocProvider(
          create: (context) =>
              CatalogBloc(context.read<CatalogRepository>())
                ..add(const LoadCatalog()),
        ),
        BlocProvider(
          create: (context) => KardexBloc(context.read<KardexRepository>()),
        ),
      ],
      child: const App(),
    ),
  );
}
