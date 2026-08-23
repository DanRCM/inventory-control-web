import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart' show StatefulNavigationShell;
import 'package:inventory_pro/features/shared/presentation/blocs/blocs.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold(this.child, {super.key});

  final StatefulNavigationShell child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SideNavigationBar(controller: child),
          const VerticalDivider(width: 1, thickness: 1),
          Flexible(
            child: Column(
              children: [
                const InventoryTopAppBar(),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class InventoryTopAppBar extends StatelessWidget {
  const InventoryTopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Row(
        children: [
          Text(
            'Gestión de Inventario',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontSize: 18),
          ),
          const Spacer(),
          const UserSelector(),
        ],
      ),
    );
  }
}

class UserSelector extends StatelessWidget {
  const UserSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Row(
          mainAxisSize: .min,
          spacing: 12.0,
          children: [
            const CircleAvatar(
              radius: 16,
              child: Icon(Icons.person_outline, size: 20),
            ),
            DropdownMenu<String>(
              selectOnly: true,
              initialSelection: state.currentUser,
              inputDecorationTheme: const InputDecorationTheme(
                border: .none,
                contentPadding: .symmetric(horizontal: 8),
              ),
              textStyle: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              onSelected: (String? newValue) {
                if (newValue != null) {
                  context.read<AuthBloc>().add(ChangeActiveUser(newValue));
                }
              },
              dropdownMenuEntries: state.availableUsers
                  .map<DropdownMenuEntry<String>>((String value) {
                    return DropdownMenuEntry<String>(
                      value: value,
                      label: value,
                    );
                  })
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}

class SideNavigationBar extends StatelessWidget {
  const SideNavigationBar({required this.controller, super.key});

  final StatefulNavigationShell controller;

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      selectedIndex: controller.currentIndex,
      onDestinationSelected: controller.goBranch,
      extended: true,
      backgroundColor: Theme.of(
        context,
      ).colorScheme.surface.withValues(alpha: 0.2),
      indicatorColor: Theme.of(
        context,
      ).colorScheme.primary.withValues(alpha: 0.1),
      unselectedLabelTextStyle: TextStyle(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        fontSize: 12,
      ),
      selectedLabelTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      leading: const NavigationRailLeading(),
      destinations: const [
        NavigationRailDestination(
          icon: Icon(Icons.dashboard_outlined),
          selectedIcon: Icon(Icons.dashboard),
          label: Text('Panel de Control'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.inventory_2_outlined),
          selectedIcon: Icon(Icons.inventory_2),
          label: Text('Catálogo de Productos'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.swap_horiz_outlined),
          selectedIcon: Icon(Icons.swap_horiz),
          label: Text('Transacciones'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.history_outlined),
          selectedIcon: Icon(Icons.history),
          label: Text('Registro Kardex'),
        ),
      ],
    );
  }
}

class NavigationRailLeading extends StatelessWidget {
  const NavigationRailLeading({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'InventoryPro',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: -0.5,
            ),
          ),
          Text(
            'Suite Empresarial',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
