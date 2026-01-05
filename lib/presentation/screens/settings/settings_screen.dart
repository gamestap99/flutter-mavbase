import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mavbase/core/extensions/extensions.dart';
import 'package:mavbase/domain/blocs/settings/settings_bloc.dart';
import 'package:mavbase/presentation/screens/settings/settings_screen_desktop.dart';
import 'package:mavbase/presentation/screens/settings/settings_screen_mobile.dart';

/// Settings screen entry point
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        if (context.isDesktop) {
          return const SettingsScreenDesktop();
        } else {
          return const SettingsScreenMobile();
        }
      },
    );
  }
}
