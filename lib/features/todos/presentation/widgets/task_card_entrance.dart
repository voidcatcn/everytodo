import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_motion.dart';

class TaskCardEntrance extends StatefulWidget {
  const TaskCardEntrance({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  State<TaskCardEntrance> createState() => _TaskCardEntranceState();
}

class _TaskCardEntranceState extends State<TaskCardEntrance>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;

    final motion = AppMotion.of(context);
    _controller = AnimationController(vsync: this, duration: motion.emphasized);
    _timer = Timer(motion.staggerDelay(widget.index), () {
      if (mounted) _controller?.forward();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) return widget.child;

    return AnimatedBuilder(
      animation: controller,
      child: widget.child,
      builder: (context, child) {
        final value = Curves.easeOutCubic.transform(controller.value);
        return Opacity(
          opacity: 0.001 + value * 0.999,
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - value)),
            child: child,
          ),
        );
      },
    );
  }
}
