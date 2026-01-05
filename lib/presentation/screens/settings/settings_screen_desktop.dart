import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mavbase/domain/blocs/settings/settings_bloc.dart';

/// Settings screen for Desktop
class SettingsScreenDesktop extends StatelessWidget {
  const SettingsScreenDesktop({super.key});

  static const List<Color> _availableColors = [
    Colors.deepPurple,
    Colors.blue,
    Colors.teal,
    Colors.green,
    Colors.orange,
    Colors.red,
    Colors.pink,
    Colors.indigo,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          NavigationRail(
            selectedIndex: 0,
            onDestinationSelected: (_) {},
            labelType: NavigationRailLabelType.all,
            leading: const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Icon(Icons.settings, size: 32),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.palette_outlined),
                selectedIcon: Icon(Icons.palette),
                label: Text('Theme'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.info_outline),
                selectedIcon: Icon(Icons.info),
                label: Text('About'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),

          // Main content
          Expanded(
            child: BlocBuilder<SettingsBloc, SettingsState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        children: [
                          Text(
                            'Settings',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const Spacer(),
                          TextButton.icon(
                            onPressed: () {
                              context.read<SettingsBloc>().add(const SettingsReset());
                            },
                            icon: const Icon(Icons.restore),
                            label: const Text('Reset'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // Settings grid
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Theme mode card
                          Expanded(
                            child: Card(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          state.isDarkMode
                                              ? Icons.dark_mode
                                              : Icons.light_mode,
                                          size: 32,
                                        ),
                                        const SizedBox(width: 12),
                                        Text(
                                          'Theme Mode',
                                          style: Theme.of(context).textTheme.titleLarge,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 24),
                                    SwitchListTile(
                                      title: const Text('Dark Mode'),
                                      subtitle: Text(
                                        state.isDarkMode
                                            ? 'Currently using dark theme'
                                            : 'Currently using light theme',
                                      ),
                                      value: state.isDarkMode,
                                      onChanged: (_) {
                                        context.read<SettingsBloc>().add(
                                              const SettingsThemeModeToggled(),
                                            );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 24),

                          // Color card
                          Expanded(
                            child: Card(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.palette,
                                          size: 32,
                                          color: state.primaryColor,
                                        ),
                                        const SizedBox(width: 12),
                                        Text(
                                          'Primary Color',
                                          style: Theme.of(context).textTheme.titleLarge,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 24),
                                    Wrap(
                                      spacing: 12,
                                      runSpacing: 12,
                                      children: _availableColors.map((color) {
                                        final isSelected = state.primaryColor == color;
                                        return InkWell(
                                          onTap: () {
                                            context.read<SettingsBloc>().add(
                                                  SettingsPrimaryColorChanged(color),
                                                );
                                          },
                                          borderRadius: BorderRadius.circular(25),
                                          child: Container(
                                            width: 50,
                                            height: 50,
                                            decoration: BoxDecoration(
                                              color: color,
                                              shape: BoxShape.circle,
                                              border: isSelected
                                                  ? Border.all(
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .onSurface,
                                                      width: 3,
                                                    )
                                                  : null,
                                            ),
                                            child: isSelected
                                                ? const Icon(
                                                    Icons.check,
                                                    color: Colors.white,
                                                  )
                                                : null,
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
