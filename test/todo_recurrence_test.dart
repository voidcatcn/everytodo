import 'package:every_todo/features/todos/domain/todo_recurrence.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('weekly recurrence advances strictly after the current date', () {
    final recurrence = TodoRecurrence.weekly(DateTime.wednesday);

    final next = recurrence.nextOccurrence(DateTime(2026, 12, 9));
    final after = recurrence.nextOccurrence(DateTime(2026, 12, 10));

    expect(next, DateTime(2026, 12, 16));
    expect(after, DateTime(2026, 12, 16));
  });

  test('monthly recurrence supports first day and short months', () {
    final firstDay = TodoRecurrence.monthly(1);
    final lastDay = TodoRecurrence.monthly(31);

    expect(
      firstDay.nextOccurrence(DateTime(2026, 12, 7)),
      DateTime(2027, 1, 1),
    );
    expect(lastDay.nextOccurrence(DateTime(2027, 2, 1)), DateTime(2027, 2, 28));
  });

  test('recurrence JSON round trip preserves the schedule', () {
    final recurrence = TodoRecurrence.weekly(DateTime.friday);
    final restored = TodoRecurrence.fromJson(recurrence.toJson());

    expect(restored, recurrence);
  });
}
