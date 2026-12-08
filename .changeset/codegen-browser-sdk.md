---
"portone_flutter": minor
---

`@portone/browser-sdk` v0.2.2 소스 스키마에 따라 타입을 동기화합니다.

**호환성이 깨지는 변경:** 결제·빌링키 발급·발급 후 결제에서 `galaxia` bypass 인자와 관련 타입을 제거했습니다. 기존 연동 코드는 `PaymentBypass`, `IssueBillingKeyBypass`, `IssueBillingKeyAndPayBypass`에 전달하던 `galaxia:` 인자와 관련 타입 import를 제거해 주세요. 갤럭시아 결제 자체는 계속 지원되며, `ITEM_CODE`는 PortOne이 처리합니다.
