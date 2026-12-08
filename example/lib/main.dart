import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:portone_flutter_example/screens/certification.dart';
import 'package:portone_flutter_example/screens/certification_result.dart';
import 'package:portone_flutter_example/screens/certification_test.dart';
import 'package:portone_flutter_example/screens/home.dart';
import 'package:portone_flutter_example/screens/payment.dart';
import 'package:portone_flutter_example/screens/payment_result.dart';
import 'package:portone_flutter_example/screens/payment_test.dart';
import 'package:portone_flutter_example/screens/v2_payment_test.dart';
import 'package:portone_flutter_example/screens/v2_payment.dart';
import 'package:portone_flutter_example/screens/v2_payment_result.dart';
import 'package:portone_flutter_example/screens/v2_identity_verification_test.dart';
import 'package:portone_flutter_example/screens/v2_identity_verification.dart';
import 'package:portone_flutter_example/screens/v2_identity_verification_result.dart';

void main() {
  runApp(IamportApp());
}

class IamportApp extends StatefulWidget {
  @override
  _IamportAppState createState() => _IamportAppState();
}

class _IamportAppState extends State<IamportApp> {
  static const Color primaryColor = Color(0xff344e81);

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        statusBarColor: Colors.transparent,
      ),
    );
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    return MaterialApp(
      initialRoute: '/',
      theme: ThemeData(primaryColor: primaryColor),
      routes: {
        '/': (_) => Home(),
        '/payment-test': (_) => PaymentTest(),
        '/payment': (_) => Payment(),
        '/payment-result': (_) => PaymentResult(),
        '/certification-test': (_) => CertificationTest(),
        '/certification': (_) => Certification(),
        '/certification-result': (_) => CertificationResult(),
        '/v2-payment-test': (_) => V2PaymentTest(),
        '/v2-payment': (_) => V2Payment(),
        '/v2-payment-result': (_) => V2PaymentResult(),
        '/v2-identity-verification-test': (_) => V2IdentityVerificationTest(),
        '/v2-identity-verification': (_) => V2IdentityVerification(),
        '/v2-identity-verification-result': (_) =>
            V2IdentityVerificationResult(),
      },
    );
  }
}
