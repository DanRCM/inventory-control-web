import 'package:flutter/material.dart';

import '../core/themes/kinetic_ledger_theme.dart';
import 'app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: KineticLedgerTheme.dark,
    );
  }
}
