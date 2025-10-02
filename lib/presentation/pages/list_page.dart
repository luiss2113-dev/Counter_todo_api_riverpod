import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_widget_counter/domain/todo_model.dart';
import 'package:riverpod_widget_counter/presentation/providers/todo_provider.dart';

class ListPage extends ConsumerWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Page')),
      body: const ListTodoBody(),
    );
  }
}

class ListTodoBody extends ConsumerWidget {
  const ListTodoBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Todo>> listTodo = ref.watch(todoProvider);
    return switch (listTodo) {
      AsyncData(:final value) => ListView.builder(
        itemCount: value.length,
        itemBuilder: (context, index) {
          final todo = value[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(child: Text(todo.title)),
                const SizedBox(width: 10),

                Icon(
                  todo.completed
                      ? Icons.check_circle
                      : Icons.pending_actions_outlined,
                  color: todo.completed ? Colors.green : Colors.orange,
                ),
              ],
            ),
          );
        },
      ),
      AsyncLoading() => const Center(child: CircularProgressIndicator()),
      AsyncError(:final error) => Center(child: Text('Error: $error')),
    };
  }
}
