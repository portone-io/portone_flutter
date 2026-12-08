import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portone_flutter/v2/model/response/payment_response.dart';
import 'package:portone_flutter_example/main.dart';

void main() {
  testWidgets('The V2 sample routes from the form to a result and back home', (
    tester,
  ) async {
    await tester.pumpWidget(IamportApp());
    await tester.pumpAndSettle();

    final paymentButton = find.text('V2 결제');
    await tester.ensureVisible(paymentButton);
    await tester.tap(paymentButton);
    await tester.pumpAndSettle();
    expect(find.text('포트원 V2 결제 테스트'), findsOneWidget);

    // Simulate the widget callback without opening a WebView or making a payment.
    Navigator.of(tester.element(find.byType(Form))).pushReplacementNamed(
      '/v2-payment-result',
      arguments: PaymentResponse(
        transactionType: 'PAYMENT',
        paymentId: 'example-payment',
        txId: 'example-transaction',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('example-payment'), findsOneWidget);

    final returnButton = find.text('돌아가기');
    await tester.ensureVisible(returnButton);
    await tester.tap(returnButton);
    await tester.pumpAndSettle();
    expect(paymentButton, findsOneWidget);
    expect(
      tester.state<NavigatorState>(find.byType(Navigator)).canPop(),
      isFalse,
    );
  });
}
