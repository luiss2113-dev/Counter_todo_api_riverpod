import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_widget_counter/presentation/pages/counter_page.dart';
import 'package:riverpod_widget_counter/presentation/pages/list_page.dart';
import 'package:riverpod_widget_counter/presentation/providers/theme_provider.dart';

void main() {
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ref.watch(themeNotifierProvider).getTheme(),
      initialRoute: '/',
      routes: {
        '/': (context) => const CounterPage(),
        '/list': (context) => const ListPage(),
      },
    );
  }
}
