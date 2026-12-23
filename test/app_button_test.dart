import 'package:flutter/material.dart';
import 'package:flutter_design_system/core/common/widgets/app_button.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final variant in AppButtonVariant.values) {
    testWidgets('$variant blocks repeated taps while loading and recovers', (tester) async {
      var taps = 0;

      Future<void> render({bool loading = false, bool enabled = true}) async {
        await tester.pumpWidget(MaterialApp(
          home: Scaffold(
            body: AppButton(
              label: 'Save',
              variant: variant,
              isLoading: loading,
              onPressed: enabled ? () { taps++; } : null,
            ),
          ),
        ));
      }

      final button = find.byType(AppButton);
      await render();
      await tester.tap(button);
      expect(taps, 1);

      await render(loading: true);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(button);
      await tester.tap(button);
      expect(taps, 1);

      await render(enabled: false);
      await tester.tap(button);
      expect(taps, 1);

      await render();
      expect(find.byType(CircularProgressIndicator), findsNothing);
      await tester.tap(button);
      expect(taps, 2);
    });
  }
}
