# HealthyMe - Flutter 현업 개발 스타일 학습 프로젝트

## 📋 프로젝트 개요
- **프로젝트명**: HealthyMe (건강 리마인더 앱)
- **목적**: 현업 Flutter 개발 패턴 학습 및 포트폴리오 제작
- **핵심 기능**: 물 마시기, 자세 교정, 눈 휴식, 스트레칭, 심호흡 알림

## 🚀 완료된 작업들

### 1. 프로젝트 구조 설계 ✅
```
lib/
├── core/
│   ├── constants/
│   ├── services/
│   └── utils/
├── features/
│   └── home/
│       ├── models/
│       ├── providers/
│       ├── screens/
│       └── widgets/
├── providers/
│   └── user_provider.dart
├── shared/
│   ├── features/models/
│   └── widgets/
└── main.dart
```

### 2. 상태 관리 - Riverpod 설정 ✅
- **패키지**: flutter_riverpod ^2.6.1
- **패턴**: 수동 Riverpod (안정성 고려)
- **Provider**: UserProvider (AsyncValue<UserModel?>)

### 3. 데이터 모델 ✅
- **UserModel**: JSON 직렬화 지원
- **GenderType**: enum with extensions
- **SharedPreferences**: 로컬 저장소

### 4. 네비게이션 시스템 ✅
- **go_router**: 현업 표준 라우팅
- **Shell Route**: 공통 레이아웃 (AppBar + Drawer)
- **Auto-redirect**: 미로그인시 signup 화면 이동

### 5. 재사용 컴포넌트 ✅
- **CustomTextField**: 폼 입력용 공통 위젯
- **MainShell**: 공통 레이아웃 위젯
- **Form Validation**: 실시간 유효성 검사

### 6. 화면 구현 ✅
- **SignupScreen**: 회원가입 (닉네임, 나이, 성별)
- **HomeScreen**: 대시보드 (진행률, 차트, 통계)
- **RouterTestScreen**: 네비게이션 테스트

## 🔧 현재 사용 중인 패키지들
```yaml
dependencies:
  flutter_riverpod: ^2.6.1
  go_router: ^16.2.0
  shared_preferences: ^2.5.3
  google_fonts: ^6.3.0
  intl: ^0.20.2
```

## 🎯 현재 진행 중인 작업

### Provider 통합 작업 (진행 중)
- HomeScreen → ConsumerStatefulWidget 전환
- SharedPreferences 로직 → Provider 사용
- 전역 상태 관리 구현

**현재 이슈**: 
- HomeScreen에서 SharedPreferences와 Provider 혼재 사용 중
- build 메소드 에러 해결 필요

## 📝 다음 단계 계획

### Phase 1: Provider 완전 통합
1. HomeScreen Provider 전환 완료
2. SignupScreen Provider 사용
3. MainShell Drawer에 사용자 정보 표시

### Phase 2: 핵심 기능 구현
1. 알림 설정 화면 (ReminderScreen)
2. 통계 화면 개선
3. 설정 화면

### Phase 3: 고도화
1. 로딩/에러 상태 처리
2. 애니메이션 추가
3. 테스트 코드 작성

## 🎨 현업 개발 패턴 적용

### 1. Clean Architecture
- Feature-first 폴더 구조
- Provider 패턴 상태 관리
- Repository 패턴 (향후 적용)

### 2. 코드 품질
- Null safety 준수
- 에러 핸들링
- 타입 안전성

### 3. 사용자 경험
- 로딩 상태 표시
- 폼 검증
- 직관적인 네비게이션

## 🚨 학습된 트러블슈팅

### 1. 패키지 버전 충돌
- **문제**: riverpod_generator 호환성 이슈
- **해결**: 수동 Riverpod으로 전환

### 2. SharedPreferences 웹 호환성
- **문제**: 브라우저에서 플러그인 초기화 에러
- **해결**: WidgetsFlutterBinding.ensureInitialized() 추가

### 3. GoRouter와 Provider 통합
- **문제**: redirect에서 Provider 직접 사용 불가
- **해결**: SharedPreferences 직접 사용 + 화면에서 Provider 사용

## 💡 현업 인사이트
- 안정성 > 최신 기술
- 점진적 리팩터링
- 에러 핸들링의 중요성
- 사용자 경험 우선 설계

---
*마지막 업데이트: 2025-08-28*