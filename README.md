# 관광지 검색 웹사이트 (React + Spring Boot + MySQL)

## 구성
- `frontend`: React(Vite) 기반 UI/UX
- `backend`: Spring Boot REST API
- `backend/src/main/resources/schema.sql`: MySQL DDL

## 핵심 기능
- 서울/부산 등 전국 지역 필터
- 카테고리 + 키워드 검색
- 평점/리뷰수 정렬 기반 TOP 30 조회
- 카드형 감성 UI

## DB 준비
```bash
mysql -u root -p < backend/src/main/resources/schema.sql
```

## 백엔드 실행
```bash
cd backend
mvn spring-boot:run
```

## 프론트엔드 실행
```bash
cd frontend
npm install
npm run dev
```

## API 예시
`GET /api/tourist-spots?region=서울&category=자연&keyword=공원&size=30`
