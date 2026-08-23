import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_pro/core/network/api_client.dart';
import 'package:inventory_pro/features/catalog/data/repositories_impl/catalog_repository_impl.dart';
import 'package:inventory_pro/features/catalog/presentation/blocs/blocs.dart';
import 'package:inventory_pro/features/dashboard/data/repositories_impl/dashboard_repository_impl.dart';
import 'package:inventory_pro/features/kardex/data/repositories_impl/kardex_repository_impl.dart';
import 'package:inventory_pro/features/kardex/presentation/blocs/blocs.dart';
import 'package:inventory_pro/features/shared/presentation/blocs/blocs.dart';
import 'package:inventory_pro/features/transactions/data/repositories_impl/transactions_repository_impl.dart';
import 'package:provider/provider.dart';

import 'app/app.dart';

void main() {
  final apiClient = ApiClient();

  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => apiClient),
        BlocProvider(create: (_) => AuthBloc()),
        RepositoryProvider(create: (_) => CatalogRepositoryImpl(apiClient)),
        RepositoryProvider(create: (_) => KardexRepositoryImpl(apiClient)),
        RepositoryProvider(create: (_) => DashboardRepositoryImpl(apiClient)),
        RepositoryProvider(
          create: (_) => TransactionsRepositoryImpl(apiClient),
        ),
        BlocProvider(
          create: (context) =>
              CatalogBloc(context.read<CatalogRepositoryImpl>())
                ..add(const LoadCatalog()),
        ),
        BlocProvider(
          create: (context) => KardexBloc(context.read<KardexRepositoryImpl>()),
        ),
      ],
      child: const App(),
    ),
  );
}
