import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medi_reminder/presentation/widgets/wave_header.dart';

void main() {
  testWidgets('variant changes animate on the mounted wave header', (
    tester,
  ) async {
    var variant = 0;
    late StateSetter update;
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            update = setState;
            return WaveHeader(
              key: const ValueKey('auth-wave-header'),
              height: 260,
              variant: variant,
              child: const SizedBox.expand(),
            );
          },
        ),
      ),
    );
    final mountedState = tester.state(find.byType(WaveHeader));

    update(() => variant = 1);
    await tester.pump();
    expect(
      identical(mountedState, tester.state(find.byType(WaveHeader))),
      isTrue,
    );
    await tester.pump(const Duration(milliseconds: 560));

    update(() => variant = 2);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 560));
    expect(find.byKey(const ValueKey('auth-wave-header')), findsOneWidget);
  });
}
