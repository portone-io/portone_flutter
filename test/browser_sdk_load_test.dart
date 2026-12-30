import 'package:flutter/widgets.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portone_flutter/v1/iamport_certification.dart';
import 'package:portone_flutter/v1/iamport_payment.dart';
import 'package:portone_flutter/v1/model/certification_data.dart';
import 'package:portone_flutter/v1/model/payment_data.dart';
import 'package:portone_flutter/v1/widget/iamport_webview.dart';
import 'package:portone_flutter/v2/model/entity/currency.dart';
import 'package:portone_flutter/v2/model/entity/payment_pay_method.dart';
import 'package:portone_flutter/v2/model/request/identity_verification_request.dart';
import 'package:portone_flutter/v2/model/request/payment_request.dart';
import 'package:portone_flutter/v2/model/response/identity_verification_response.dart';
import 'package:portone_flutter/v2/model/response/payment_response.dart';
import 'package:portone_flutter/v2/portone_identity_verification.dart';
import 'package:portone_flutter/v2/portone_payment.dart';
import 'package:portone_flutter/v2/widget/portone_webview.dart';

class _Controller extends Fake implements InAppWebViewController {
  _Controller(this.started);
  final bool started;
  late String script;

  @override
  Future<dynamic> evaluateJavascript({
    required String source,
    ContentWorld? contentWorld,
  }) async {
    script = source;
    return started;
  }
}

class _Context extends Fake implements BuildContext {}

void main() {
  const code = 'BrowserSdkLoadFailed';

  testWidgets('V1 returns a failed callback when IMP is missing', (
    tester,
  ) async {
    final results = <Map<String, String>>[];
    final views = [
      IamportPayment(
            userCode: 'store',
            data: PaymentData(
              payMethod: 'card',
              merchantUid: 'order',
              amount: 1000,
              buyerTel: '01000000000',
              appScheme: 'test',
            ),
            callback: results.add,
          ).build(_Context())
          as IamportWebView,
      IamportCertification(
            userCode: 'store',
            data: CertificationData(merchantUid: 'order'),
            callback: results.add,
          ).build(_Context())
          as IamportWebView,
    ];
    for (final view in views) {
      final controller = _Controller(false);
      view.executeJS(controller);
      await tester.pump();
      expect(controller.script, contains('if (!window.IMP) return false'));
      expect(results.single['error_code'], code);
      expect(results.single['success'], 'false');
      expect(results.single['merchant_uid'], 'order');
      results.clear();
    }
  });

  testWidgets('V2 payment distinguishes load failures from SDK errors', (
    tester,
  ) async {
    final results = <PaymentResponse>[];
    final view =
        PortonePayment(
              data: PaymentRequest(
                storeId: 'store',
                paymentId: 'pay',
                orderName: 'test',
                totalAmount: 1000,
                currency: Currency.KRW,
                payMethod: PaymentPayMethod.CARD,
                appScheme: 'test',
              ),
              callback: results.add,
            ).build(_Context())
            as PortoneWebView;
    final controller = _Controller(false);
    view.executeJS(controller);
    await tester.pump();
    expect(controller.script, contains('if (!window.PortOne) return false'));
    expect(results.single.code, code);
    expect(results.single.paymentId, 'pay');
    expect(results.single.txId, isEmpty);
    results.clear();
    view.executeJS(_Controller(true));
    await tester.pump();
    expect(results, isEmpty);
    view.onError('denied');
    expect(results.single.code, 'SDK_ERROR');
    expect(results.single.message, 'denied');
  });

  testWidgets('V2 identity verification preserves the request ID', (
    tester,
  ) async {
    final results = <IdentityVerificationResponse>[];
    final view =
        PortoneIdentityVerification(
              data: IdentityVerificationRequest(
                storeId: 'store',
                identityVerificationId: 'verify',
              ),
              callback: results.add,
            ).build(_Context())
            as PortoneWebView;
    view.executeJS(_Controller(false));
    await tester.pump();
    expect(results.single.code, code);
    expect(results.single.identityVerificationId, 'verify');
    expect(results.single.identityVerificationTxId, isEmpty);
  });
}
