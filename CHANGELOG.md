# portone_flutter

## 1.2.0

### Minor Changes

- [#208](https://github.com/portone-io/portone_flutter/pull/208) [`d526c67`](https://github.com/portone-io/portone_flutter/commit/d526c672afa0b5add96bff998aea2eaf5ee5c721) Thanks [@CirnoV](https://github.com/CirnoV)! - `@portone/browser-sdk` v0.2.3 소스 스키마에 따라 타입을 동기화합니다.

## 1.1.1

### Patch Changes

- [`198a1f0`](https://github.com/portone-io/portone_flutter/commit/198a1f00dc3f331eaf1edd51df7e5c4e40fc98cb) Thanks [@CirnoV](https://github.com/CirnoV)! - Android 웹뷰에서 iframe 안의 카드사 앱 호출(KB국민카드 등)이 ERR_UNKNOWN_URL_SCHEME 에러 페이지로 바뀌어 결제가 끊기던 문제를 수정합니다.

- [`836d5fc`](https://github.com/portone-io/portone_flutter/commit/836d5fcf71563f6414a4edbf53bc3948e6786835) Thanks [@CirnoV](https://github.com/CirnoV)! - iOS 웹뷰에서 키보드가 입력창을 가리거나 화면이 아래로 밀리던 문제를 수정합니다.

## 1.1.0

### Minor Changes

- [#196](https://github.com/portone-io/portone_flutter/pull/196) [`f6a942a`](https://github.com/portone-io/portone_flutter/commit/f6a942ae10b9fe61df6d32f78e5e0b659669daf1) Thanks [@CirnoV](https://github.com/CirnoV)! - Android Gradle Plugin(AGP) 9 이상에서 발생하던 Android 빌드 오류를 수정합니다.
  
  Kotlin Gradle Plugin을 직접 적용하지 않도록 변경하여 AGP 9의 built-in Kotlin(`android.builtInKotlin=true`)을 지원하고, 의존 플러그인(`app_links`)의 요구사항에 맞춰 Android `compileSdk`를 36으로 올렸습니다. 이에 따라 최소 요구사항이 Flutter 3.44 / Dart 3.12로 상향됩니다.

### Patch Changes

- [#195](https://github.com/portone-io/portone_flutter/pull/195) [`c598441`](https://github.com/portone-io/portone_flutter/commit/c598441141e15eb00b4e5f0b40d5d6c948026df9) Thanks [@CirnoV](https://github.com/CirnoV)! - `@portone/browser-sdk` v0.1.13 릴리즈에 따라 타입을 동기화합니다.

## 1.0.5

### Patch Changes

- [#185](https://github.com/portone-io/portone_flutter/pull/185) [`b7ddf57`](https://github.com/portone-io/portone_flutter/commit/b7ddf5712d9c03626006e1f76392745b737d79ef) Thanks [@CirnoV](https://github.com/CirnoV)! - `@portone/browser-sdk` v0.1.11 릴리즈에 따라 타입을 동기화합니다.

- [#190](https://github.com/portone-io/portone_flutter/pull/190) [`249641a`](https://github.com/portone-io/portone_flutter/commit/249641ac93806fe3bf7c06d84e6d784cbb6cdc6c) Thanks [@CirnoV](https://github.com/CirnoV)! - V1 결제·본인인증 웹뷰에서 외부 앱에 전달하는 URL의 원본 대소문자를 보존합니다.

## 1.0.4

### Patch Changes

- [#180](https://github.com/portone-io/portone_flutter/pull/180) [`c51270e`](https://github.com/portone-io/portone_flutter/commit/c51270e65a1de6c82ea94ede60417f6d70644262) Thanks [@CirnoV](https://github.com/CirnoV)! - V2 결제/본인인증 웹뷰에서 외부 앱(카드사·ISP 등)이 실행되지 않던 문제를 수정합니다.

  Android 11(API 30) 이상에서 `canLaunchUrl`이 앱 설치 여부와 무관하게 false를 반환하여 외부 앱이 열리지 않던 문제를 해결하고, 앱 미설치 시 마켓(스토어)으로 이동하는 fallback을 추가했습니다. 또한 intent:// URL 파싱을 보강하여 `#Intent;` 파라미터가 없는 URL 등 예외적인 입력에서도 오류가 발생하지 않도록 했습니다.

## 1.0.3

### Patch Changes

- [#174](https://github.com/portone-io/portone_flutter/pull/174) [`9260cee`](https://github.com/portone-io/portone_flutter/commit/9260cee8a37f149f1eeee87569efeb8476fe3969) Thanks [@CirnoV](https://github.com/CirnoV)! - `@portone/browser-sdk` v0.1.9 릴리즈에 따라 타입을 동기화합니다.

## 1.0.2

### Patch Changes

- [#168](https://github.com/portone-io/portone_flutter/pull/168) [`f104edc`](https://github.com/portone-io/portone_flutter/commit/f104edc3552d8ec5a8fd051b876266022cc127de) Thanks [@CirnoV](https://github.com/CirnoV)! - `@portone/browser-sdk` v0.1.7 릴리즈에 따라 타입을 동기화합니다.

- [#169](https://github.com/portone-io/portone_flutter/pull/169) [`d7e12b2`](https://github.com/portone-io/portone_flutter/commit/d7e12b2c0dde2918e2543ea133f0572c598a406a) Thanks [@CirnoV](https://github.com/CirnoV)! - 배포 자동화 설정을 추가하고, Flutter 및 Dart 개발 환경 설정을 최신화했습니다.

  Android Jetifier를 비활성화하고 불필요한 예제 앱 의존성을 제거했으며, Dart 포맷 및 자동 수정 사항을 적용했습니다.

## [1.0.1](https://github.com/portone-io/portone_flutter/tree/v1.0.1)

- iOS에서 브랜드페이 진입 시 정상적으로 동작하지 않던 문제를 해결했습니다.

## [1.0.0](https://github.com/portone-io/portone_flutter/tree/v1.0.0)

- V2 결제 및 본인인증 기능을 추가했습니다.
- V1 코드를 `lib/v1/`로 이동했습니다. (breaking change)
- WebView 라이브러리를 `flutter_inappwebview`로 교체했습니다.
- Dart SDK ^3.10.0 / Flutter >=3.38.1 이상을 요구합니다.
- V2 모델을 코드젠 기반으로 자동 생성하도록 변경했습니다.
- 0.12.x에서 업그레이드 시 [v1.0.0 마이그레이션 가이드](MIGRATION.md)를 참고하세요.

## [0.12.1](https://github.com/portone-io/portone_flutter/tree/v0.12.1)

- tierCode 결제창 호출 기능을 추가했습니다.

## [0.12.0](https://github.com/portone-io/portone_flutter/tree/v0.12.0)

- Flutter 3.28 컴파일 오류의 원인인 iamport_webview_flutter 에서 v1 android embedding 제거

## [0.11.0](https://github.com/portone-io/portone_flutter/tree/v0.11.0)

- portone_flutter 패키지로 이전

## [0.10.21](https://github.com/portone/portone_flutter/tree/v0.10.21)

- iamport_flutter discontinued 안내 추가

## [0.10.20](https://github.com/portone/portone_flutter/tree/v0.10.20)

- Flutter 3.27.0 부터 발생하는 오류를 해결했습니다.

## [0.10.19](https://github.com/portone-io/portone_flutter/tree/v0.10.19)

- 안드로이드 gradle plugin 버전을 8.4.2로 업데이트했습니다.
- uni_links를 app_links로 변경했습니다.

## [0.10.18](https://github.com/portone-io/portone_flutter/tree/v0.10.18)

- customer_id 파라미터를 추가했습니다.

## [0.10.17](https://github.com/portone-io/portone_flutter/tree/v0.10.17)

- 누락된 네이버페이 전용 파라미터들을 추가했습니다.

## [0.10.16](https://github.com/portone-io/portone_flutter/tree/v0.10.16)

- 현금영수증 노출 관련 파라미터들을 추가했습니다.

## [0.10.15](https://github.com/portone-io/portone_flutter/tree/v0.10.15)

- 앱 실행 방식 개선 후 오류를 해결하였습니다.

## [0.10.14](https://github.com/portone-io/portone_flutter/tree/v0.10.14)

- 앱 실행 방식을 개선했습니다.

## [0.10.13](https://github.com/portone-io/portone_flutter/tree/v0.10.13)

- 헥토파이낸셜 전용 파라미터를 추가했습니다.

## [0.10.12](https://github.com/portone-io/portone_flutter/tree/v0.10.12)

- 본인인증시 임의의 user agent를 넣을 수 있는 기능을 추가했습니다.

## [0.10.11](https://github.com/portone-io/portone_flutter/tree/v0.10.11)

- 안드로이드에서 이니시스 간편결제 아이콘이 깨지는 문제를 해결했습니다.
- flutter sdk 버전 조건을 수정했습니다.

## [0.10.10](https://github.com/portone-io/portone_flutter/tree/v0.10.10)

- 본인인증 pg 파라미터를 추가했습니다.

## [0.10.9](https://github.com/portone-io/portone_flutter/tree/v0.10.9)

- 토스페이먼츠 전용 파라미터를 추가했습니다.
- v3, KB 앱스킴들을 추가했습니다.

## [0.10.8](https://github.com/portone-io/portone_flutter/tree/v0.10.8)

- 키움페이(다우, 페이조아) 전용 파라미터를 추가했습니다.

## [0.10.7](https://github.com/portone-io/portone_flutter/tree/v0.10.7)

- 네이버페이 비밀번호 패드에서 클릭이 잘 되지 않는 문제를 해결했습니다.

## [0.10.6](https://github.com/portone-io/portone_flutter/tree/v0.10.6)

- Javascript SDK 버전을 변경했습니다.
- 토스페이먼츠를 추가했습니다.

## [0.10.5](https://github.com/portone-io/portone_flutter/tree/v0.10.5)

- 코틀린 버전을 1.7.20으로 업데이트했습니다.

## [0.10.4](https://github.com/portone-io/portone_flutter/tree/v0.10.4)

- 할부개월수 파라미터가 제대로 들어가도록 수정했습니다.

## [0.10.3](https://github.com/portone-io/portone_flutter/tree/v0.10.3)

- kcpProducts 파라미터를 추가했습니다.

## [0.10.2](https://github.com/portone-io/portone_flutter/tree/v0.10.2)

- 웹뷰 컴포넌트들에 gestureRecognizers 파라미터를 추가했습니다.

## [0.10.1+4](https://github.com/portone-io/portone_flutter/tree/v0.10.1+4)

- json_serializable 및 json_annotation의 버전 제약조건을 완화했습니다.

## [0.10.1+3](https://github.com/portone-io/portone_flutter/tree/v0.10.1+3)

- gradle kotlin 플러그인 버전을 업데이트했습니다.
- amount 값을 int 대신 num으로 받을 수 있도록 변경했습니다.

## [0.10.1+2](https://github.com/portone-io/portone_flutter/tree/v0.10.1+2)

- confirm_url 지원을 추가했습니다.

## [0.10.1+1](https://github.com/portone-io/portone_flutter/tree/v0.10.1+1)

- README 예제 및 링크를 수정했습니다.
- 일부 기기에서 의도치 않게 확대가 되는 기능을 차단했습니다.

## [0.10.1](https://github.com/portone-io/portone_flutter/tree/v0.10.1)

- 안드로이드 12에서 웹뷰에서 키보드가 나타니지 않는 문제를 해결했습니다.
- 임의의 m_redirect_url을 받고 처리할 수 있도록 수정했습니다.
- 본인인증시 팝업 파라미터를 추가했습니다.(명시적 false 필요할 경우 사용)

## [0.10.0](https://github.com/portone-io/portone_flutter/tree/v0.10.0)

- 예제 UI를 개선했습니다.
- 로딩 컴포넌트가 보이지 않는 문제를 해결했습니다.
- 로딩 컴포넌트 및 AppBar 커스터마이징 기능을 개선했습니다.
- json 라이브러리를 json_serializable로 교체했습니다.
- 우리페이 확대에 따른 우리WON뱅킹 지원을 추가했습니다.
- [iOS] 연속적인 자바스크립트 실행으로 인해 불필요한 로그가 생성되지 않도록 수정했습니다.

## [0.10.0-dev.6](https://github.com/portone-io/portone_flutter/tree/v0.10.0-dev.6)

- [안드로이드] 다날 일반결제에서 페이북을 통해 결제할 때 앱을 실행시 발생하는 오류를 해결했습니다.

## [0.10.0-dev.5](https://github.com/portone-io/portone_flutter/tree/v0.10.0-dev.5)

- [안드로이드] 리뉴얼된 다날 본인인증 UI에서 PASS 앱 실행을 위한 m_redirect_url을 추가했습니다.

## [0.10.0-dev.4](https://github.com/portone-io/portone_flutter/tree/v0.10.0-dev.4)

- JS SDK를 v1.2.0로 업데이트했습니다.
- 스마트로를 추가했습니다.

## [0.10.0-dev.3](https://github.com/portone-io/portone_flutter/tree/v0.10.0-dev.3)

- 토스 지원을 추가했습니다.
- 네이버페이 결제형에서 발생하는 json에 불필요한 값이 들어가는 오류를 수정했습니다.

## [0.10.0-dev.2](https://github.com/portone-io/portone_flutter/tree/v0.10.0-dev.2)

- [안드로이드] NH카드 V3 url 파싱 에러를 해결했습니다.
- [ios] 리브 앱 지원을 추가했습니다.
- 우리페이 앱 지원 종료에 따른 우리WON카드 지원을 추가했습니다.
- L.PAY 및 L.POINT 앱 통합에 따른 L.POINT 지원을 추가했습니다.
- 네이버페이 앱 로그인 기능을 추가했습니다.
- webview_flutter 사용에 따른 웹뷰 충돌을 해결했습니다.

## [0.10.0-dev.1](https://github.com/portone-io/portone_flutter/tree/v0.10.0-dev.1)

- [안드로이드] 외부 앱 로딩 방식을 변경했습니다.
- flutter v2로의 마이그레이션 및 dart 버전 업그레이드에 따른 null safety에 대한 대응을 완료했습니다.
- 네이버페이 및 체크아웃 결제용 파라미터를 추가했습니다.
- 일부 pg 결제화면에서 javascript 팝업이 제대로 나타나지 않는 현상을 해결했습니다.
- 결제 데이터를 json으로 변환하는 방식을 변경했습니다.
- 페이나우 지원을 추가했습니다.

## [0.9.15](https://github.com/portone-io/portone_flutter/tree/v0.9.15)

- [안드로이드] 코틀린 환경에서 registerWith 함수가 트리거되지 않는 상황을 대비해 ActivityAware 인터페이스를 implement 하도록 로직을 추가하였습니다.

## [0.9.14](https://github.com/portone-io/portone_flutter/tree/v0.9.14)

- [안드로이드] API 30 지원을 위해 url_launcher의 canLaunch 코드를 제거하였습니다.

## [0.9.13](https://github.com/portone-io/portone_flutter/tree/v0.9.13)

- [다날 - 휴대폰 소액결제] 주문명이 중복되는 것을 방지하기 위해 company 파라메터를 추가하였습니다.

## [0.9.12](https://github.com/portone-io/portone_flutter/tree/v0.9.12)

- [안드로이드] KG이니시스 - 실시간계좌이체시 국민리브, NH앱캐시, NG상상뱅크, BNK경남은행 앱의 링크가 누락된 부분을 추가하였습니다.
- uni_links 패키지의 버전을 0.4.0으로 올렸습니다.

## [0.9.11](https://github.com/portone-io/portone_flutter/tree/v0.9.11)

- 스마일페이, 차이페이, 페이플, 알리페이 예제 코드를 추가하였습니다.
- 다날 - 본인인증 방식을 리디렉션 방식으로 변경하였습니다.

## [0.9.10](https://github.com/portone-io/portone_flutter/tree/v0.9.10)

- iamport javascript sdk 버전을 v1.1.8로 올렸습니다.
- 안드로이드6에서 결제/본인인증 창 미렌더링 이슈를 해결하였습니다.

## [0.9.9](https://github.com/portone-io/portone_flutter/tree/v.0.9.9)

- 농협 올원페이 앱 스킴 값 오타를 수정하였습니다.
- build시 필요하지 않은 asset을 제거하기 위해 pubspec.yaml 파일을 수정하였습니다.

## [0.9.8](https://github.com/portone-io/portone_flutter/tree/v0.9.8)

- 할부개월수 설정 파라미터 오타를 고쳤습니다.

## [0.9.6](https://github.com/portone-io/portone_flutter/tree/v0.9.6)

- niceMobileV2를 true로 기본으로 적용하고 이와 관련된 실시간 계좌이체 대비 코드를 적용하였습니다.

## [0.9.5](https://github.com/portone-io/portone_flutter/tree/v0.9.5)

- 이니시스, 나이스 그리고 다날 일반결제시 제공기간 표기를 위한 파라미터(period)를 추가하였습니다.

## [0.9.4](https://github.com/portone-io/portone_flutter/tree/v0.9.4)

- 안드로이드에서 NH농협카드 일반결제시, intent uri를 파싱할때 발생하는 exception을 처리하였습니다.

## [0.9.3](https://github.com/portone-io/portone_flutter/tree/v0.9.3)

- CupertinoNavigationBar 지원을 위한 로직을 추가하였습니다.

## [0.9.2](https://github.com/portone-io/portone_flutter/tree/v0.9.2)

- 3rd-party 앱 URL scheme값에 하나멤버스를 추가하였습니다.

## [0.9.1](https://github.com/portone-io/portone_flutter/tree/v0.9.1)

- Health suggestions을 적용하였습니다.

## [0.9.0](https://github.com/portone-io/portone_flutter/tree/v0.9.0)

- IOS 및 안드로이드 플러터 프로젝트에서 아임포트 일반/정기결제 및 휴대폰 본인인증 연동 기능을 제공합니다.
