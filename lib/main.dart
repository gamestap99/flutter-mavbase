import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:mavbase/di/injection.dart';
import 'package:mavbase/domain/blocs/home/home_bloc.dart';
import 'package:mavbase/domain/blocs/settings/settings_bloc.dart';
import 'package:mavbase/presentation/screens/home/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize dependencies
  await initDependencies();

  // Initialize Sentry for production error logging
  if (kReleaseMode) {
    await SentryFlutter.init(
      (options) {
        options.dsn = 'YOUR_SENTRY_DSN_HERE'; // Replace with your DSN
        options.tracesSampleRate = 1.0;
      },
      appRunner: () => runApp(const MyApp()),
    );
  } else {
    runApp(const MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Provide SettingsBloc at root level for theme management
    return BlocProvider(
      create: (_) => sl<SettingsBloc>(),
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, settingsState) {
          return MaterialApp(
            title: 'Mavbase',
            debugShowCheckedModeBanner: false,
            // Theme is controlled by SettingsBloc
            theme: settingsState.themeData,
            home: BlocProvider(
              create: (context) => sl<HomeBloc>(),
              child: const HomeScreen(),
            ),
          );
        },
      ),
    );
  }
}
