// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// This will create a provider named `TodoProvider`
/// which will cache the result of this function.

@ProviderFor(todo)
const todoProvider = TodoProvider._();

/// This will create a provider named `TodoProvider`
/// which will cache the result of this function.

final class TodoProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Todo>>,
          List<Todo>,
          FutureOr<List<Todo>>
        >
    with $FutureModifier<List<Todo>>, $FutureProvider<List<Todo>> {
  /// This will create a provider named `TodoProvider`
  /// which will cache the result of this function.
  const TodoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoHash();

  @$internal
  @override
  $FutureProviderElement<List<Todo>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Todo>> create(Ref ref) {
    return todo(ref);
  }
}

String _$todoHash() => r'4fc31b0de46b5226a35f91338577f9197d3988ee';

@ProviderFor(TodoActivity)
const todoActivityProvider = TodoActivityProvider._();

final class TodoActivityProvider
    extends $AsyncNotifierProvider<TodoActivity, List<Todo>> {
  const TodoActivityProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoActivityProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoActivityHash();

  @$internal
  @override
  TodoActivity create() => TodoActivity();
}

String _$todoActivityHash() => r'34f053c7253007129b33cd3c67d93d379e514c0a';

abstract class _$TodoActivity extends $AsyncNotifier<List<Todo>> {
  FutureOr<List<Todo>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Todo>>, List<Todo>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Todo>>, List<Todo>>,
              AsyncValue<List<Todo>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
