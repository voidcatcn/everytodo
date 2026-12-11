import 'package:every_todo/features/settings/domain/app_settings.dart';
import 'package:every_todo/features/settings/domain/settings_repository.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:every_todo/features/todos/domain/todo_repository.dart';

class FakeTodoRepository implements TodoRepository {
  FakeTodoRepository([List<TodoItem>? initial])
    : stored = initial == null ? null : List<TodoItem>.of(initial);

  List<TodoItem>? stored;
  int saveFailuresRemaining = 0;
  Object? loadError;

  @override
  Future<List<TodoItem>?> load() async {
    if (loadError case final error?) throw error;
    return stored;
  }

  @override
  Future<void> save(List<TodoItem> todos) async {
    if (saveFailuresRemaining > 0) {
      saveFailuresRemaining--;
      throw StateError('Simulated save failure');
    }
    stored = List<TodoItem>.of(todos);
  }
}

class FakeSettingsRepository implements SettingsRepository {
  FakeSettingsRepository([this.stored]);

  AppSettings? stored;
  final List<AppSettings> writes = <AppSettings>[];

  @override
  Future<AppSettings?> load() async => stored;

  @override
  Future<void> save(AppSettings settings) async {
    stored = settings;
    writes.add(settings);
  }
}
