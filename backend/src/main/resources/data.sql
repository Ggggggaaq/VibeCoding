USE tourdb;

INSERT INTO region (region_name, sort_order) VALUES
('서울',1),('부산',2),('인천',3),('대구',4),('광주',5),('대전',6),('제주',7),('경기',8)
ON DUPLICATE KEY UPDATE sort_order = VALUES(sort_order);

INSERT INTO category (category_name, sort_order) VALUES
('랜드마크',1),('자연',2),('박물관',3),('테마파크',4),('해변',5),('야경',6)
ON DUPLICATE KEY UPDATE sort_order = VALUES(sort_order);

INSERT INTO content_menu (menu_key, label, display_order) VALUES
('all', '전체 추천', 1),
('trending', '지금 인기', 2),
('nature', '자연 명소', 3),
('city-night', '도시 야경', 4),
('family', '가족 여행', 5)
ON DUPLICATE KEY UPDATE label = VALUES(label), display_order = VALUES(display_order);

INSERT INTO tourist_spot
(name, region, city, rating, review_count, short_description, image_url, address, category, source_url)
VALUES
('경복궁','서울','종로구',4.8,18231,'조선 왕조의 품격을 느낄 수 있는 대표 궁궐.','https://images.unsplash.com/photo-1538485399081-7c89751f89c3?auto=format&fit=crop&w=1200&q=80','서울 종로구 사직로 161','랜드마크','https://korean.visitkorea.or.kr'),
('북촌한옥마을','서울','종로구',4.7,13920,'전통 한옥 골목과 감성 카페를 함께 즐기는 산책 코스.','https://images.unsplash.com/photo-1526483360412-f4dbaf036963?auto=format&fit=crop&w=1200&q=80','서울 종로구 계동길 37','랜드마크','https://korean.visitkorea.or.kr'),
('남산서울타워','서울','용산구',4.8,21440,'서울 전경을 한눈에 담는 대표 야경 스팟.','https://images.unsplash.com/photo-1590510475241-3f53f54aa6b8?auto=format&fit=crop&w=1200&q=80','서울 용산구 남산공원길 105','야경','https://korean.visitkorea.or.kr'),
('해운대해수욕장','부산','해운대구',4.9,26550,'사계절 내내 사랑받는 부산 대표 해변.','https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1200&q=80','부산 해운대구 우동','해변','https://korean.visitkorea.or.kr'),
('광안리해수욕장','부산','수영구',4.8,19200,'광안대교와 함께 즐기는 로맨틱한 야경 해변.','https://images.unsplash.com/photo-1473116763249-2faaef81ccda?auto=format&fit=crop&w=1200&q=80','부산 수영구 광안해변로 219','야경','https://korean.visitkorea.or.kr'),
('감천문화마을','부산','사하구',4.6,11452,'형형색색 골목과 포토존이 가득한 문화 마을.','https://images.unsplash.com/photo-1477587458883-47145ed94245?auto=format&fit=crop&w=1200&q=80','부산 사하구 감내2로 203','랜드마크','https://korean.visitkorea.or.kr'),
('송도해상케이블카','부산','서구',4.7,10204,'바다 위를 가로지르는 짜릿한 케이블카 체험.','https://images.unsplash.com/photo-1472396961693-142e6e269027?auto=format&fit=crop&w=1200&q=80','부산 서구 송도해변로 171','테마파크','https://korean.visitkorea.or.kr'),
('제주 성산일출봉','제주','서귀포시',4.9,22321,'일출 명소로 유명한 제주 대표 자연유산.','https://images.unsplash.com/photo-1512100356356-de1b84283e18?auto=format&fit=crop&w=1200&q=80','제주 서귀포시 성산읍 일출로 284-12','자연','https://korean.visitkorea.or.kr'),
('우도','제주','제주시',4.8,15431,'에메랄드 바다와 해안도로 드라이브의 성지.','https://images.unsplash.com/photo-1500375592092-40eb2168fd21?auto=format&fit=crop&w=1200&q=80','제주 제주시 우도면','자연','https://korean.visitkorea.or.kr'),
('인천 차이나타운','인천','중구',4.5,8721,'이국적인 거리 풍경과 먹거리 탐방 코스.','https://images.unsplash.com/photo-1528164344705-47542687000d?auto=format&fit=crop&w=1200&q=80','인천 중구 차이나타운로 56-14','랜드마크','https://korean.visitkorea.or.kr'),
('송도센트럴파크','인천','연수구',4.7,13420,'도심 속 수변 산책과 보트 체험이 가능한 공원.','https://images.unsplash.com/photo-1494526585095-c41746248156?auto=format&fit=crop&w=1200&q=80','인천 연수구 컨벤시아대로 160','자연','https://korean.visitkorea.or.kr'),
('수원화성','경기','수원시',4.8,14220,'유네스코 세계문화유산으로 지정된 성곽.','https://images.unsplash.com/photo-1518002054494-3a6f94352e9e?auto=format&fit=crop&w=1200&q=80','경기 수원시 장안구 영화동 320-2','랜드마크','https://korean.visitkorea.or.kr'),
('에버랜드','경기','용인시',4.8,25100,'가족 단위 여행객에게 인기 높은 테마파크.','https://images.unsplash.com/photo-1513883049090-d0b7439799bf?auto=format&fit=crop&w=1200&q=80','경기 용인시 처인구 포곡읍 에버랜드로 199','테마파크','https://korean.visitkorea.or.kr'),
('팔공산','대구','대구광역시',4.6,6400,'사계절 풍경이 아름다운 대구 대표 산악 명소.','https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=1200&q=80','대구 동구 팔공산로 199길','자연','https://korean.visitkorea.or.kr'),
('국립광주박물관','광주','북구',4.4,3201,'호남 지역 역사와 문화 유물을 한눈에 볼 수 있는 박물관.','https://images.unsplash.com/photo-1505664194779-8beaceb93744?auto=format&fit=crop&w=1200&q=80','광주 북구 하서로 110','박물관','https://korean.visitkorea.or.kr'),
('한밭수목원','대전','서구',4.5,5100,'도심 속 힐링 산책 코스로 인기 있는 대규모 수목원.','https://images.unsplash.com/photo-1476041800959-2f6bb412c8ce?auto=format&fit=crop&w=1200&q=80','대전 서구 둔산대로 169','자연','https://korean.visitkorea.or.kr');
