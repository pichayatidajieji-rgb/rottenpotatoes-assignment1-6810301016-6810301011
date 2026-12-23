# Rotten Potatoes — Assignment #1 (Iteration 0)

[![CI](https://github.com/pichayatidajieji-rgb/rottenpotatoes-assignment1-6810301016-6810301011/actions/workflows/ci.yml/badge.svg)](https://github.com/pichayatidajieji-rgb/rottenpotatoes-assignment1-6810301016-6810301011/actions)

## สรุปงาน
- **ขอบเขต:** รวบรวมและปรับ User Stories ของระบบ Rotten Potatoes เป็น 6 ข้อบน GitHub Issues พร้อมจัดลำดับความสำคัญและ Story Points บน GitHub Projects (`W05 Assignment 1`)
- **หลักฐานประกอบ:** Lo-fi storyboard และ story cards ใน `docs/lofi/` รวมถึงการทำ peer review ข้ามทีมกับกลุ่ม `Wipawee12`
- **สถานะปัจจุบัน (Iteration 0):** ทั้ง 6 stories อยู่ในสถานะ `Todo` / `Backlog` (รวม 10 points) ยังไม่ได้ผูก PR หรือเริ่ม implement โค้ดของ Assignment #1

## สรุป User Stories ทั้ง 6 ข้อ (Issues #1–#6)
| Issue | Story | Priority / Points | Acceptance Criteria (สั้น) | อ้างอิงไฟล์/เทสต์ |
| :--- | :--- | :--- | :--- | :--- |
| #1 | Filter movies by rating | High (1st) / 2 pts | กรองตาม `G, PG, PG-13, R, NC-17` คืนลิสต์แก้ไม่ได้; ไม่เจอคืนลิสต์ว่าง | `src/test/resources/features/movie_filter.feature` |
| #2 | Sort movies newest first | High (2nd) / 2 pts | เรียงวันฉายใหม่ไปเก่า; แคตตาล็อกว่างคืนลิสต์ว่างไม่พัง | `src/test/resources/features/movie_sort.feature` |
| #3 | Enforce movie release policy | High (3rd) / 2 pts | ปี `>= 1930`; ตั้งแต่ `1968-11-01` ต้องมีเรตติ้ง (ขาดโยน `IllegalArgumentException`) | `ReleasePolicyTest`, `src/test/resources/features/movie_policy.feature` |
| #4 | Reject duplicate movie titles | Medium / 1 pt | กันชื่อซ้ำไม่สนตัวพิมพ์เล็ก-ใหญ่ (โยน `IllegalArgumentException`) | `MovieCatalogTest#rejectsDuplicateTitlesIgnoringCase` |
| #5 | Search movie by title | Medium / 2 pts | ค้นหาชื่อไม่สนตัวพิมพ์เล็ก-ใหญ่; ไม่เจอคืน `Optional.empty()` | Domain/Catalog search |
| #6 | Show empty state when catalog or filter has no results | Low / 1 pt | แสดงข้อความแจ้งไม่พบหนังแทนหน้าจอว่างหรือเออเรอร์ | Catalog / filter view |

## ตารางความเสี่ยง (Risk Register)
| ความเสี่ยง | ผลกระทบ | แนวทางรับมือ |
| :--- | :--- | :--- |
| Requirement/Acceptance Criteria ยังไม่ครบ edge case | แก้โค้ดและเทสต์ซ้ำใน Iteration ถัดไป | ใช้ผล peer review (เช่น Story 2, 5, 6) ปรับ spec ก่อนเริ่มทำ |
| Story Points/จำนวน story ยังไม่ตรงเกณฑ์เต็ม | อาจโดนทักตอนตรวจหลักฐาน | แจ้งสถานะตรงตามจริงและวางแผนแตก/เพิ่ม story ในรอบถัดไป |
| CI หรือ coverage ล้มเมื่อเริ่มผูก PR | Merge เข้า `main` ไม่ได้ | รัน `./mvnw -B verify` และตรวจ Checkstyle/JaCoCo ก่อนเปิด PR |

## การอ้างอิง
1. Fox, A., & Patterson, D. — *Engineering Software as a Service* 
2. Sommerville, I. — *Software Engineering*

## การใช้ AI
- ใช้ผู้ช่วย AI ในการช่วยสรุปโครงร่างเอกสาร จัดระเบียบหัวข้อ และซ้อมอธิบายหน้างาน โดยทีมเป็นผู้ตรวจสอบความถูกต้องเทียบกับไฟล์จริงใน repository และ GitHub Issues ก่อน push