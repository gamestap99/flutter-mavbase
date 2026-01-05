import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mavbase/domain/blocs/home/home_bloc.dart';
import 'package:mavbase/domain/blocs/settings/settings_bloc.dart';
import 'package:mavbase/presentation/screens/settings/settings_screen.dart';

/// Home screen for Mobile devices
/// 
/// Demonstrates:
/// - BLoC for data loading (HomeBloc)
/// - BLoC for local UI state (counter) - replacing setState
/// - No StatefulWidget needed!
class HomeScreenMobile extends StatelessWidget {
  const HomeScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mavbase'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Settings button
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<SettingsBloc>(),
                    child: const SettingsScreen(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return switch (state.status) {
            HomeStatus.initial => const Center(
                child: Text('Press refresh to load'),
              ),
            HomeStatus.loading => const Center(
                child: CircularProgressIndicator(),
              ),
            HomeStatus.failure => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 48, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      state.errorMessage ?? 'Something went wrong',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<HomeBloc>().add(const HomeRefreshRequested());
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            HomeStatus.success => RefreshIndicator(
                onRefresh: () async {
                  context.read<HomeBloc>().add(const HomeRefreshRequested());
                },
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    // Header
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.phone_android, color: Colors.blue),
                                const SizedBox(width: 8),
                                Text(
                                  'Mobile View',
                                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                        color: Colors.blue,
                                      ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              state.data?.title ?? '',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              state.data?.description ?? '',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // ============================================================
                    // Counter Section - BLoC replacing setState
                    // ============================================================
                    Card(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Text(
                              'Counter (BLoC State)',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'No setState() - managed by HomeBloc',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              '${state.counter}',
                              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Decrement button
                                IconButton.filled(
                                  onPressed: () {
                                    // Event dispatch instead of setState
                                    context.read<HomeBloc>().add(
                                          const HomeCounterDecremented(),
                                        );
                                  },
                                  icon: const Icon(Icons.remove),
                                ),
                                const SizedBox(width: 16),
                                // Reset button
                                TextButton(
                                  onPressed: () {
                                    context.read<HomeBloc>().add(
                                          const HomeCounterReset(),
                                        );
                                  },
                                  child: const Text('Reset'),
                                ),
                                const SizedBox(width: 16),
                                // Increment button
                                IconButton.filled(
                                  onPressed: () {
                                    // Event dispatch instead of setState
                                    context.read<HomeBloc>().add(
                                          const HomeCounterIncremented(),
                                        );
                                  },
                                  icon: const Icon(Icons.add),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Items list
                    ...?state.data?.items.map(
                      (item) => Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Icon(_getIcon(item.icon)),
                          ),
                          title: Text(item.name),
                          subtitle: Text('ID: ${item.id}'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Tapped: ${item.name}')),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          };
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<HomeBloc>().add(const HomeLoadRequested());
        },
        child: const Icon(Icons.refresh),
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
