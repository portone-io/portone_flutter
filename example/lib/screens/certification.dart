import 'package:material_ui/material_ui.dart';
import 'package:portone_flutter/v1/iamport_certification.dart';
import 'package:portone_flutter/v1/model/certification_data.dart';

class Certification extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, Object?>;
    String userCode = arguments['userCode'] as String;
    CertificationData data = arguments['data'] as CertificationData;

    return IamportCertification(
      appBar: AppBar(
        title: Text('포트원 V1 본인인증'),
        centerTitle: true,
        titleTextStyle: TextStyle(fontSize: 24, color: Colors.white),
        backgroundColor: Colors.blue,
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
              Image.asset('assets/images/iamport-logo.png'),
              Padding(padding: EdgeInsets.symmetric(vertical: 15)),
              Text('잠시만 기다려주세요...', style: TextStyle(fontSize: 20.0)),
            ],
          ),
        ),
      ),
      userCode: userCode,
      data: data,
      callback: (Map<String, String> result) {
        if (!context.mounted) return;
        Navigator.of(
          context,
        ).pushReplacementNamed('/certification-result', arguments: result);
      },
    );
  }
}
