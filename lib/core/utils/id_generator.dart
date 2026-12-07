import 'dart:math';

final Random _random = Random();

String generateTodoId() {
  final timestamp = DateTime.now().microsecondsSinceEpoch;
  final suffix = _random.nextInt(0x7fffffff).toRadixString(36);
  return '$timestamp-$suffix';
}
