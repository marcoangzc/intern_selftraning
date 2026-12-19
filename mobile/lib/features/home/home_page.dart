import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/router/app_router.gr.dart';
import '../auth/presentation/auth_controller.dart';

/// Shell page: app bar + bottom navigation. AutoTabsScaffold shows the active child
/// route (CheckIn / History / Trends) defined under HomeRoute in app_router.dart.
@RoutePage()
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authControllerProvider);

    return AutoTabsScaffold(
      routes: const [CheckInRoute(), HistoryRoute(), TrendsRoute()],
      appBarBuilder: (context, tabsRouter) => AppBar(
        title: Text('Hi, ${session?.displayName ?? ''}'),
        actions: [
          IconButton(
            tooltip: 'Report an incident',
            icon: const Icon(Icons.report_outlined),
            onPressed: () => context.router.push(const IncidentRoute()),
          ),
          IconButton(
            tooltip: 'Log out',
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(authControllerProvider.notifier).logout();
              context.router.replaceAll([const LoginRoute()]);
            },
          ),
        ],
      ),
      bottomNavigationBuilder: (context, tabsRouter) => NavigationBar(
        selectedIndex: tabsRouter.activeIndex,
        onDestinationSelected: tabsRouter.setActiveIndex,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.mood), label: 'Check-in'),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
          NavigationDestination(icon: Icon(Icons.show_chart), label: 'Trends'),
        ],
      ),
    );
  }
}
