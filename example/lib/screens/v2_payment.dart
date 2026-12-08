import 'package:material_ui/material_ui.dart';
import 'package:portone_flutter/v2/portone_payment.dart';
import 'package:portone_flutter/v2/model/request/payment_request.dart';
import 'package:portone_flutter/v2/model/response/payment_response.dart';

class V2Payment extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, Object?>;
    PaymentRequest data = arguments['data'] as PaymentRequest;

    return PortonePayment(
      appBar: AppBar(
        title: Text('포트원 V2 결제'),
        centerTitle: true,
        titleTextStyle: TextStyle(fontSize: 24, color: Colors.white),
        backgroundColor: Colors.indigo,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      initialChild: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              Padding(padding: EdgeInsets.symmetric(vertical: 15)),
              Text('잠시만 기다려주세요...', style: TextStyle(fontSize: 20.0)),
            ],
          ),
        ),
      ),
      data: data,
      callback: (PaymentResponse response) {
        if (!context.mounted) return;
        Navigator.of(
          context,
        ).pushReplacementNamed('/v2-payment-result', arguments: response);
      },
    );
  }
}
