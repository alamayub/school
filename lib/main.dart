import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'config/themes.dart';
import 'providers/school_provider.dart';
import 'screens/root_screen.dart';
import 'screens/school_registration.dart';
import 'widgets/generic/loader.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends HookConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final schoolAsync = ref.watch(schoolProvider);

    return MaterialApp(
      title: 'School App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: schoolAsync.when(
        loading: () => const Scaffold(body: Loader()),
        error: (e, _) => Scaffold(body: Center(child: Text("Error: $e"))),
        data: (school) {
          if (school == null) {
            return const SchoolRegistrationScreen();
          } else {
            return const RootScreen();
          }
        },
      ),
    );
  }
}
