---
"portone_flutter": patch
---

결제 또는 본인인증 WebView에서 브라우저 SDK 스크립트를 불러오지 못하면 콜백에 `BrowserSdkLoadFailed` 코드를 전달합니다. V1에서는 `error_code`, V2에서는 `code`로 확인할 수 있습니다.
