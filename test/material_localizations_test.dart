import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show ElevatedButton;
import 'package:portone_flutter/v1/widget/iamport_error.dart';
import 'package:portone_flutter/v1/widget/iamport_webview.dart';

void main() {
  testWidgets(
    'The V1 error page can render without a standalone Material host',
    (tester) async {
      final navigatorKey = GlobalKey<NavigatorState>();
      await tester.pumpWidget(
        WidgetsApp(
          color: const Color(0xffffffff),
          navigatorKey: navigatorKey,
          pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
            settings: settings,
            pageBuilder: (context, _, _) => builder(context),
          ),
          home: const Center(child: Text('Host page')),
        ),
      );

      navigatorKey.currentState!.push(
        PageRouteBuilder<void>(
          pageBuilder: (_, _, _) =>
              IamportError(ActionType.payment, 'Test error'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Test error'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(find.bySubtype<ElevatedButton>());
      await tester.pumpAndSettle();

      expect(find.text('Host page'), findsOneWidget);
      expect(find.text('Test error'), findsNothing);
    },
  );
}
