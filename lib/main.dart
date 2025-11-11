import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'src/app/router/app_router.dart';
import 'src/app/theme/theme.dart';

void main() {
  runApp(const ProviderScope(child: IdeaApp()));
}

class IdeaApp extends ConsumerWidget {
  const IdeaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp(
      title: 'I D E A',
      debugShowCheckedModeBanner: false,
      theme: theme.light,
      darkTheme: theme.dark,
      themeMode: ThemeMode.dark,
      home: router,
    );
  }
}
