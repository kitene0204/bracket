# 대진표 매니저

배드민턴·테니스 토너먼트와 조별리그 대진표를 만들고 결과를 Supabase에 계속 쌓는 웹앱.

- 토너먼트: 홀수 팀이면 라운드마다 뽑기로 부전승
- 조별리그: 조당 3~5팀, 순위 자동 계산, 조별 1·2위로 토너먼트 진행
- 저장: Supabase `bracket_events` 표 (처음 한 번 `setup.sql`을 SQL Editor에서 실행)
- 설명 페이지: `explainer.html`
