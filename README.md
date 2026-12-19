# Rotten Potatoes — Assignment #1 (310-2205 วิศวกรรมซอฟต์แวร์ 2/2569)

[![ci](https://github.com/pichayatidajieji-rgb/rottenpotatoes-assignment1-6810301016-6810301011/actions/workflows/ci.yml/badge.svg)](https://github.com/pichayatidajieji-rgb/rottenpotatoes-assignment1-6810301016-6810301011/actions)

Repository นี้ต่อยอดจาก Lab L4 (`rottenpotatoes-pair-6810301016-6810301011`) เพื่อทำ **Assignment #1 (Week 5)** โดยแยกส่วนงาน requirements, prioritization, Lo-Fi storyboards, acceptance tests และ verification ให้ชัดเจน

- **Team / Pair:** `6810301016`, `6810301011`
- **GitHub Project Board:** `W05 Assignment 1`
- **Issues:** `#1`–`#6` (Story 1–6)

## User Stories & 2-Round Prioritization

| Issue | Story | Priority (Round 1) | Story Points | Order (Round 2 / Board) |
| :--- | :--- | :--- | :---: | :--- |
| `#1` | Story 1: Filter movies by rating | High | 2 | 1 |
| `#2` | Story 2: Sort movies newest first | High | 2 | 2 |
| `#3` | Story 3: Enforce movie release policy | High | 2 | 3 |
| `#4` | Story 4: Reject duplicate movie titles | Medium | 1 | 4 |
| `#5` | Story 5: Search movie by title | Medium | 2 | 5 |
| `#6` | Story 6: Show empty state when catalog or filter has no results | Low | 1 | 6 |

- **Customer Proxy Confirmation:** รอ/แนบหลักฐานคอมเมนต์ยืนยันลำดับจาก Customer Proxy ใน Issue หรือ Project Board (เก็บภาพหน้าจอประกอบการส่ง)

## Lo-Fi Storyboards

- เพิ่มไฟล์ภาพหรือลิงก์ storyboard ของทีมไว้ที่นี่ (เช่น `docs/storyboards/` หรือแนบในรายงานส่งงาน)

## Cucumber Acceptance Tests

ไฟล์ feature อยู่ภายใต้ `src/test/resources/features/`:

- `movie_filter.feature` — Story 1 (happy path & sad path)
- `movie_sort.feature` — Story 2 (happy path & sad path)
- `movie_policy.feature` — Story 3 (happy path & sad path)

Step definitions อยู่ภายใต้ `src/test/java/th/ac/cdti/rottenpotatoes/acceptance/MovieSteps.java`

## วิธี build และตรวจคุณภาพ

Requires JDK 25 (`java -version`).

```bash
./mvnw -B verify      # macOS / Linux
mvnw.cmd -B verify    # Windows
```

ผลตรวจล่าสุด (Latest Verification)
Cucumber (RunCucumberTest): 6 tests, 0 failures, 0 errors

Unit / Test Suite: 52 tests, 0 failures, 0 errors

JaCoCo Coverage Gate: Passed (All coverage checks have been met.)

Checkstyle: 0 Checkstyle violations

Maven Build: BUILD SUCCESS

## โครงสร้าง

.github/workflows/ci.yml                         CI: build + test + coverage ทุกครั้งที่ push
docs/                                            เอกสาร / AI log / storyboard
pom.xml                                          Java 25, Spring Boot 4.1.2, JaCoCo, Checkstyle
src/main/java/th/ac/cdti/rottenpotatoes/domain/  โดเมนหลัก (Movie, MovieCatalog, Rating)
src/test/java/th/ac/cdti/rottenpotatoes/acceptance/ Cucumber runner & MovieSteps.java
src/test/resources/features/                     movie_filter.feature, movie_sort.feature, movie_policy.feature