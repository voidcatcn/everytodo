import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_motion.dart';
import '../layout/app_layout.dart';

double snapMinuteSliderValue(
  double value, {
  required double step,
  required double threshold,
}) {
  if (step <= 0 || threshold <= 0) return value;
  final nearest = (value / step).roundToDouble() * step;
  return (value - nearest).abs() <= threshold ? nearest : value;
}

class MinuteSliderField extends StatefulWidget {
  const MinuteSliderField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    required this.unitLabel,
    this.min = 0,
    this.max = 240,
    this.snapStep = 10,
    this.snapThreshold = 3,
    this.textFieldKey,
    this.sliderKey,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;
  final String unitLabel;
  final int min;
  final int max;
  final int snapStep;
  final double snapThreshold;
  final Key? textFieldKey;
  final Key? sliderKey;

  @override
  State<MinuteSliderField> createState() => _MinuteSliderFieldState();
}

class _MinuteSliderFieldState extends State<MinuteSliderField> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value.toString());
    _focusNode = FocusNode()..addListener(_handleFocusChanged);
  }

  @override
  void didUpdateWidget(covariant MinuteSliderField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_focusNode.hasFocus && widget.value != oldWidget.value) {
      _controller.text = widget.value.toString();
    }
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChanged)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final motion = AppMotion.of(context);
    final layout = AppLayoutMetrics.of(context);
    final watch = layout.isWatch;
    final sliderValue = widget.value.clamp(widget.min, widget.max).toDouble();
    final label = Text(
      widget.label,
      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
    );
    final field = TextField(
      key: widget.textFieldKey,
      controller: _controller,
      focusNode: _focusNode,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
      ],
      decoration: InputDecoration(
        suffixText: widget.unitLabel,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 14,
          vertical: watch ? 20 : 12,
        ),
      ),
      onChanged: (value) {
        final parsed = int.tryParse(value);
        if (parsed == null) return;
        widget.onChanged(parsed < widget.min ? widget.min : parsed);
      },
    );
    final slider = SliderTheme(
      data: SliderTheme.of(context).copyWith(
        trackHeight: watch ? 8 : null,
        thumbShape: watch
            ? const RoundSliderThumbShape(enabledThumbRadius: 14)
            : null,
        overlayShape: watch
            ? const RoundSliderOverlayShape(overlayRadius: 28)
            : null,
      ),
      child: Slider(
        key: widget.sliderKey,
        value: sliderValue,
        min: widget.min.toDouble(),
        max: widget.max.toDouble(),
        divisions: null,
        label: '${widget.value} ${widget.unitLabel}',
        onChanged: (value) {
          final snapped = _snap(value);
          final minutes = snapped.round();
          _controller.text = minutes.toString();
          widget.onChanged(minutes);
        },
        activeColor: scheme.primary,
        inactiveColor: scheme.secondaryContainer,
        allowedInteraction: SliderInteraction.tapAndSlide,
        padding: const EdgeInsets.symmetric(horizontal: 4),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (watch) ...[
          label,
          const SizedBox(height: 8),
          field,
        ] else
          Row(
            children: [
              Expanded(child: label),
              const SizedBox(width: 12),
              SizedBox(width: 116, child: field),
            ],
          ),
        SizedBox(height: watch ? 6 : 4),
        if (watch) SizedBox(height: 64, child: slider) else slider,
        const SizedBox(height: 2),
        _MinuteSliderScale(
          min: widget.min,
          max: widget.max,
          tickStep: widget.snapStep > 0 ? widget.snapStep : 10,
          unitLabel: widget.unitLabel,
          watch: watch,
        ),
        AnimatedPadding(
          duration: motion.fast,
          curve: motion.enterCurve,
          padding: EdgeInsets.only(top: widget.value > widget.max ? 4 : 0),
          child: widget.value > widget.max
              ? Text(
                  '${widget.value} ${widget.unitLabel}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  void _handleFocusChanged() {
    if (_focusNode.hasFocus) return;
    _controller.text = widget.value.toString();
    setState(() {});
  }

  double _snap(double value) {
    return snapMinuteSliderValue(
      value,
      step: widget.snapStep.toDouble(),
      threshold: widget.snapThreshold,
    );
  }
}

class _MinuteSliderScale extends StatelessWidget {
  const _MinuteSliderScale({
    required this.min,
    required this.max,
    required this.tickStep,
    required this.unitLabel,
    this.watch = false,
  });

  final int min;
  final int max;
  final int tickStep;
  final String unitLabel;
  final bool watch;

  @override
  Widget build(BuildContext context) {
    if (max <= min || tickStep <= 0) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final total = max - min;
    final labelStep = total <= 60 ? tickStep : 60;
    final tickValues = <int>{min, max};
    final firstTick = ((min + tickStep - 1) ~/ tickStep) * tickStep;
    for (var minute = firstTick; minute <= max; minute += tickStep) {
      tickValues.add(minute);
    }
    final orderedTicks = tickValues.toList()..sort();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SizedBox(
        height: watch ? 44 : 30,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final marks = <Widget>[];
            for (var index = 0; index < orderedTicks.length; index++) {
              final minute = orderedTicks[index];
              final fraction = (minute - min) / total;
              final x = width * fraction;
              final labeled =
                  minute % labelStep == 0 ||
                  index == 0 ||
                  index == orderedTicks.length - 1;

              marks.add(
                Positioned(
                  left: (x - 1).clamp(0.0, math.max(0.0, width - 2)).toDouble(),
                  top: 0,
                  child: Container(
                    key: ValueKey<String>('minute-tick-$minute'),
                    width: 2,
                    height: labeled ? 8 : 5,
                    decoration: BoxDecoration(
                      color: labeled ? scheme.outline : scheme.outlineVariant,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
              );

              if (labeled) {
                final labelWidth = watch ? 32.0 : 36.0;
                final labelLeft = index == 0
                    ? 0.0
                    : index == orderedTicks.length - 1
                    ? math.max(0.0, width - labelWidth).toDouble()
                    : (x - labelWidth / 2)
                          .clamp(0.0, math.max(0.0, width - labelWidth))
                          .toDouble();
                final labelRow = watch && (minute % (labelStep * 2) != 0)
                    ? 1
                    : 0;
                marks.add(
                  Positioned(
                    left: labelLeft,
                    top: watch ? (labelRow == 0 ? 8 : 23) : 9,
                    width: labelWidth,
                    child: ExcludeSemantics(
                      child: Text(
                        '$minute',
                        key: ValueKey<String>('minute-label-$minute'),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                );
              }
            }
            return Semantics(
              label: '$min-$max $unitLabel',
              child: Stack(clipBehavior: Clip.none, children: marks),
            );
          },
        ),
      ),
    );
  }
}
