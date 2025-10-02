import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_widget_counter/presentation/providers/counter_provider.dart';
import 'package:riverpod_widget_counter/presentation/providers/theme_provider.dart';
import 'package:riverpod_widget_counter/presentation/widgets/side_menu.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
      drawer: SideMenu(scaffoldKey: scaffoldKey),
      appBar: AppBar(actions: const [ButtonTheme()]),
      body: const HomePage(),
      floatingActionButton: Consumer(
        builder: (context, ref, child) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(
                onPressed: () {
                  final currentCounter = ref.read(counterProvider.notifier);
                  currentCounter.state++;
                },
                child: const Icon(Icons.add),
              ),
              const SizedBox(height: 10),
              FloatingActionButton(
                onPressed: () {
                  final currentCounter = ref.read(counterProvider.notifier);
                  if (currentCounter.state == 0) return;
                  currentCounter.state--;
                },
                child: const Icon(Icons.remove),
              ),
              const SizedBox(height: 10),
              FloatingActionButton(
                onPressed: () {
                  final currentCounter = ref.read(counterProvider.notifier);
                  currentCounter.state = 0;
                },
                child: const Icon(Icons.replay_outlined),
              ),
            ],
          );
        },
      ),
    );
  }
}

class ButtonTheme extends ConsumerWidget {
  const ButtonTheme({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(themeNotifierProvider).isDarkmode;
    return IconButton(
      icon: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode_outlined),
      onPressed: () {
        ref.read(themeNotifierProvider.notifier).toggleDarkMode();
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: double.infinity,
          child: Text(
            textAlign: TextAlign.center,
            'Press the counter to increment o reduce',
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        const CounterNumber(),
      ],
    );
  }
}

class CounterNumber extends ConsumerWidget {
  const CounterNumber({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int clickCounter = ref.watch(counterProvider);
    return Text(
      "$clickCounter",
      style: Theme.of(
        context,
      ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}
