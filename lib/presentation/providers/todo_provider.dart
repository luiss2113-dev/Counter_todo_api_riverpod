import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:http/http.dart' as http;
import 'package:riverpod_widget_counter/domain/todo_model.dart';

// Necessary for code-generation to work
part 'todo_provider.g.dart';

final httpClient = Provider((Ref ref) => http.Client());

/// This will create a provider named `TodoProvider`
/// which will cache the result of this function.
@riverpod
Future<List<Todo>> todo(Ref ref) async {
  // Using package:http, we fetch a random activity from the Bored API.
  final httpProvider = ref.watch(httpClient);
  final response = await httpProvider.get(
    Uri.https('jsonplaceholder.typicode.com', '/todos'),
  );

  return todoFromJson(response.body);
}

@riverpod
class TodoActivity extends _$TodoActivity {
  final List<Todo> _todoList = [];

  @override
  Future<List<Todo>> build() async {
    final response = await http.get(
      Uri.https('jsonplaceholder.typicode.com', '/todos'),
    );

    _todoList.addAll(todoFromJson(response.body));

    return _todoList;
  }

  void addTodo(Todo todo) {
    _todoList.add(todo);
    state = AsyncData(_todoList);
  }
}
