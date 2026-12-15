import 'package:every_todo/shared/widgets/minute_slider_field.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('minute slider has a magnetic snap zone around each ten minutes', () {
    expect(
      snapMinuteSliderValue(12.9, step: 10, threshold: 3),
      closeTo(10, 0.0001),
    );
    expect(
      snapMinuteSliderValue(17.1, step: 10, threshold: 3),
      closeTo(20, 0.0001),
    );
    expect(
      snapMinuteSliderValue(15.1, step: 10, threshold: 3),
      closeTo(15.1, 0.0001),
    );
  });

  testWidgets('typed values above slider range are preserved', (tester) async {
    var value = 20;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) {
              return MinuteSliderField(
                label: '预计耗时',
                value: value,
                min: 0,
                max: 240,
                snapStep: 10,
                unitLabel: '分钟',
                textFieldKey: const ValueKey<String>('minutes-input'),
                sliderKey: const ValueKey<String>('minutes-slider'),
                onChanged: (next) => setState(() => value = next),
              );
            },
          ),
        ),
      ),
    );

    await tester.enterText(
      find.byKey(const ValueKey<String>('minutes-input')),
      '999',
    );
    await tester.pump();

    final textField = tester.widget<TextField>(
      find.byKey(const ValueKey<String>('minutes-input')),
    );
    final slider = tester.widget<Slider>(
      find.byKey(const ValueKey<String>('minutes-slider')),
    );

    expect(value, 999);
    expect(textField.controller?.text, '999');
    expect(slider.value, 240);
    expect(
      find.byKey(const ValueKey<String>('minute-tick-10')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('minute-label-0')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('minute-label-60')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('minute-label-240')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey<String>('minute-label-10')), findsNothing);
  });

  testWidgets('estimated duration scale marks every ten minutes through 480', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MinuteSliderField(
            label: 'Estimated time',
            value: 30,
            min: 1,
            max: 480,
            snapStep: 10,
            unitLabel: 'min',
            onChanged: (_) {},
          ),
        ),
      ),
    );

    expect(
      find.byKey(const ValueKey<String>('minute-tick-10')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('minute-tick-480')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey<String>('minute-tick-471')), findsNothing);
    expect(
      find.byKey(const ValueKey<String>('minute-label-480')),
      findsOneWidget,
    );
  });
}
