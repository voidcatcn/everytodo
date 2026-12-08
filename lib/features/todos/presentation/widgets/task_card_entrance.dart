import 'package:material_ui/material_ui.dart';

class TaskCardEntrance extends StatelessWidget {
  const TaskCardEntrance({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
