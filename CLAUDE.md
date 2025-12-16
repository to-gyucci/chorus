# Flutter 앱

## 스택
- Clean Architecture (Presentation → Domain → Data)
- Riverpod, Supabase, fpdart

## 규칙

### 보안
- 사용자 입력 검증, 파라미터화된 쿼리 사용
- 민감 정보는 `.env`에, 하드코딩 금지

### 아키텍처
- 기능 추가 시 3개 레이어 모두 수정
- Repository는 `Either<Failure, T>` 반환
- UI에서 fold()로 에러 처리

### 파일 위치
- Entity: `domain/entities/`
- Repository: `domain/repositories/` (인터페이스), `data/repositories/` (구현)
- Model/DataSource: `data/models/`, `data/datasources/`
- Provider/UI: `presentation/providers/`, `presentation/pages/`

### 커밋
- AI 정보 제외, feat/fix/refactor/docs 사용

## 빌드
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```
