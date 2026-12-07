import 'todo_item.dart';

abstract interface class TodoRepository {
  Future<List<TodoItem>?> load();

  Future<void> save(List<TodoItem> todos);
}
