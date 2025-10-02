import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:http/http.dart' as http;
import 'package:riverpod_widget_counter/domain/todo_model.dart';
import 'package:riverpod_widget_counter/presentation/providers/todo_provider.dart';

import '../../helpers/container_test.dart';
import 'todo_provider_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  group('todo provider', () {
    late MockClient mockClient;

    setUp(() {
      mockClient = MockClient();
    });

    test(
      'returns a list of Todo when the http call completes successfully',
      () async {
        final container = createContainer(
          overrides: [httpClient.overrideWith((ref) => mockClient)],
        );
        final fakeJson = jsonEncode([
          {"userId": 1, "id": 1, "title": "Test Todo", "completed": false},
        ]);
        // Mock the http.get call
        when(
          mockClient.get(Uri.https('jsonplaceholder.typicode.com', '/todos')),
        ).thenAnswer((_) async => http.Response(fakeJson, 200));

        // Replace http.get with our mock in the provider
        final result = await container.read(todoProvider.future);

        expect(result, isA<List<Todo>>());
        expect(result.first.title, 'Test Todo');
      },
    );
  });
}
