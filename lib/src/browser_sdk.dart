import 'package:flutter_inappwebview/flutter_inappwebview.dart';

const browserSdkLoadErrorCode = 'BrowserSdkLoadFailed';
const browserSdkLoadErrorMessage = '포트원 브라우저 SDK를 불러오지 못했습니다.';

Map<String, String> v1LoadError(String? merchantUid) => {
  'success': 'false',
  'imp_success': 'false',
  if (merchantUid != null) 'merchant_uid': merchantUid,
  'error_code': browserSdkLoadErrorCode,
  'error_msg': browserSdkLoadErrorMessage,
};

enum BrowserSdk {
  v1('IMP'),
  v2('PortOne');

  const BrowserSdk(this.global);
  final String global;

  Future<void> execute(
    InAppWebViewController controller, {
    required String source,
    required void Function() onLoadError,
  }) async {
    // 같은 문서에서 SDK 로드 여부를 확인하고 요청을 시작합니다.
    final started = await controller.evaluateJavascript(
      source:
          '''
        (() => {
          if (!window.$global) return false;
          $source
          return true;
        })();
      ''',
    );
    if (started == false) onLoadError();
  }
}
