import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mavbase/core/extensions/extensions.dart';
import 'package:mavbase/domain/blocs/home/home_bloc.dart';
import 'package:mavbase/presentation/screens/home/home_screen_desktop.dart';
import 'package:mavbase/presentation/screens/home/home_screen_mobile.dart';

/// Home screen entry point
/// Detects platform and renders appropriate UI
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        // Detect platform and render appropriate UI
        if (context.isDesktop) {
          return const HomeScreenDesktop();
        } else {
          return const HomeScreenMobile();
        }
      },
    );
  }
}
