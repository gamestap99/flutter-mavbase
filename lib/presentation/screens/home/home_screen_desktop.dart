import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mavbase/domain/blocs/home/home_bloc.dart';
import 'package:mavbase/domain/blocs/settings/settings_bloc.dart';
import 'package:mavbase/presentation/screens/settings/settings_screen.dart';

/// Home screen for Desktop devices
/// 
/// Demonstrates BLoC state management:
/// - Data loading through HomeBloc
/// - Counter state managed by HomeBloc (no setState)
class HomeScreenDesktop extends StatelessWidget {
  const HomeScreenDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar Navigation
          NavigationRail(
            selectedIndex: 0,
            onDestinationSelected: (index) {
              if (index == 2) {
                // Settings
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<SettingsBloc>(),
                      child: const SettingsScreen(),
                    ),
                  ),
                );
              }
            },
            labelType: NavigationRailLabelType.all,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: FloatingActionButton(
                onPressed: () {
                  context.read<HomeBloc>().add(const HomeLoadRequested());
                },
                child: const Icon(Icons.refresh),
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.search_outlined),
                selectedIcon: Icon(Icons.search),
                label: Text('Search'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: Text('Settings'),
              ),
            ],
          ),

          const VerticalDivider(thickness: 1, width: 1),

          // Main Content
          Expanded(
            child: BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                return switch (state.status) {
                  HomeStatus.initial => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.touch_app, size: 64, color: Colors.grey),
                          const SizedBox(height: 16),
                          const Text('Click refresh button to load data'),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () {
                              context.read<HomeBloc>().add(const HomeLoadRequested());
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text('Load Data'),
                          ),
                        ],
                      ),
                    ),
                  HomeStatus.loading => const Center(
                      child: CircularProgressIndicator(),
                    ),
                  HomeStatus.failure => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline, size: 64, color: Colors.red),
                          const SizedBox(height: 16),
                          Text(
                            state.errorMessage ?? 'Something went wrong',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () {
                              context.read<HomeBloc>().add(const HomeRefreshRequested());
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  HomeStatus.success => Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header
                          Row(
                            children: [
                              const Icon(Icons.desktop_windows, color: Colors.green),
                              const SizedBox(width: 8),
                              Text(
                                'Desktop View',
                                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                      color: Colors.green,
                                    ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            state.data?.title ?? '',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.data?.description ?? '',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          const SizedBox(height: 24),

                          // Counter Section - BLoC State Management Demo
                          Card(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Counter (BLoC State)',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Replaces setState() with BLoC events',
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      IconButton.filled(
                                        onPressed: () {
                                          context.read<HomeBloc>().add(
                                                const HomeCounterDecremented(),
                                              );
                                        },
                                        icon: const Icon(Icons.remove),
                                      ),
                                      const SizedBox(width: 16),
                                      Text(
                                        '${state.counter}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineLarge
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color:
                                                  Theme.of(context).colorScheme.primary,
                                            ),
                                      ),
                                      const SizedBox(width: 16),
                                      IconButton.filled(
                                        onPressed: () {
                                          context.read<HomeBloc>().add(
                                                const HomeCounterIncremented(),
                                              );
                                        },
                                        icon: const Icon(Icons.add),
                                      ),
                                      const SizedBox(width: 16),
                                      TextButton(
                                        onPressed: () {
                                          context.read<HomeBloc>().add(
                                                const HomeCounterReset(),
                                              );
                                        },
                                        child: const Text('Reset'),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Grid of items
                          Text(
                            'Menu Items',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          Expanded(
                            child: GridView.builder(
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: 1.2,
                              ),
                              itemCount: state.data?.items.length ?? 0,
                              itemBuilder: (context, index) {
                                final item = state.data!.items[index];
                                return Card(
                                  elevation: 2,
                                  child: InkWell(
                                    onTap: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Tapped: ${item.name}')),
                                      );
                                    },
                                    borderRadius: BorderRadius.circular(12),
                                    child: Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            _getIcon(item.icon),
                                            size: 36,
                                            color:
                                                Theme.of(context).colorScheme.primary,
                                          ),
                                          const SizedBox(height: 8),
                                          Flexible(
                                            child: Text(
                                              item.name,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleSmall,
                                              textAlign: TextAlign.center,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Text(
                                            'ID: ${item.id}',
                                            style:
                                                Theme.of(context).textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                };
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIcon(String iconName) {
    return switch (iconName) {
      'dashboard' => Icons.dashboard,
      'person' => Icons.person,
      'settings' => Icons.settings,
      'notifications' => Icons.notifications,
      _ => Icons.star,
    };
  }
}
