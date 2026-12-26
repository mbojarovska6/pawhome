-- PawHome – Task 6: test data (user activity events)
-- Every event is written into ALL tables where it belongs, in one BATCH
-- (query-first modelling = the same data is stored once per query: denormalisation).

USE pawhome_events;

-- event 1: adopter 1 – login
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, details)
  VALUES (1, '2026-12-14 09:02:11+0000', e076edda-bf70-5105-a9a9-118d7eecd0c4, 'login', 'web');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, details)
  VALUES ('login', '2026-12-14', '2026-12-14 09:02:11+0000', e076edda-bf70-5105-a9a9-118d7eecd0c4, 1, 'web');
APPLY BATCH;

-- event 2: adopter 1 – search
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, details)
  VALUES (1, '2026-12-14 09:03:40+0000', 6a8ddfbb-fd47-5320-a6bd-a3b4ab26e9d5, 'search', 'species=dog, size=small');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, details)
  VALUES ('search', '2026-12-14', '2026-12-14 09:03:40+0000', 6a8ddfbb-fd47-5320-a6bd-a3b4ab26e9d5, 1, 'species=dog, size=small');
APPLY BATCH;

-- event 3: adopter 1 – view – animal 12 (Molly)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (1, '2026-12-14 09:05:02+0000', 82ef7ac4-af48-5c94-a2ff-aac8c11082f5, 'view', 12, 'Molly', 2, 'from search results');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (12, '2026-12-14', '2026-12-14 09:05:02+0000', 82ef7ac4-af48-5c94-a2ff-aac8c11082f5, 'view', 1, 'from search results');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('view', '2026-12-14', '2026-12-14 09:05:02+0000', 82ef7ac4-af48-5c94-a2ff-aac8c11082f5, 1, 12, 'Molly', 2, 'from search results');
APPLY BATCH;

-- event 4: adopter 1 – favorite – animal 12 (Molly)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id)
  VALUES (1, '2026-12-14 09:06:15+0000', a6cab448-b776-55b8-80a5-7513da538556, 'favorite', 12, 'Molly', 2);
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id)
  VALUES (12, '2026-12-14', '2026-12-14 09:06:15+0000', a6cab448-b776-55b8-80a5-7513da538556, 'favorite', 1);
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id)
  VALUES ('favorite', '2026-12-14', '2026-12-14 09:06:15+0000', a6cab448-b776-55b8-80a5-7513da538556, 1, 12, 'Molly', 2);
APPLY BATCH;

-- event 5: adopter 1 – apply – animal 12 (Molly)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (1, '2026-12-14 09:12:47+0000', 01aa8550-f0e9-597f-95ba-d3d03f766f95, 'apply', 12, 'Molly', 2, 'application #5001');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (12, '2026-12-14', '2026-12-14 09:12:47+0000', 01aa8550-f0e9-597f-95ba-d3d03f766f95, 'apply', 1, 'application #5001');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('apply', '2026-12-14', '2026-12-14 09:12:47+0000', 01aa8550-f0e9-597f-95ba-d3d03f766f95, 1, 12, 'Molly', 2, 'application #5001');
APPLY BATCH;

-- event 6: adopter 2 – login
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, details)
  VALUES (2, '2026-12-14 10:20:00+0000', 701682d0-76c0-5d85-ba88-116c8ab038d7, 'login', 'mobile');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, details)
  VALUES ('login', '2026-12-14', '2026-12-14 10:20:00+0000', 701682d0-76c0-5d85-ba88-116c8ab038d7, 2, 'mobile');
APPLY BATCH;

-- event 7: adopter 2 – view – animal 12 (Molly)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (2, '2026-12-14 10:21:30+0000', 3eed92e2-01f3-5181-bc3a-fee151827c4a, 'view', 12, 'Molly', 2, 'from home page');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (12, '2026-12-14', '2026-12-14 10:21:30+0000', 3eed92e2-01f3-5181-bc3a-fee151827c4a, 'view', 2, 'from home page');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('view', '2026-12-14', '2026-12-14 10:21:30+0000', 3eed92e2-01f3-5181-bc3a-fee151827c4a, 2, 12, 'Molly', 2, 'from home page');
APPLY BATCH;

-- event 8: adopter 2 – view – animal 31 (Coco)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (2, '2026-12-14 10:24:05+0000', 3268c0fc-b4a4-5dc3-9222-3eccbee62e41, 'view', 31, 'Coco', 1, 'from search results');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (31, '2026-12-14', '2026-12-14 10:24:05+0000', 3268c0fc-b4a4-5dc3-9222-3eccbee62e41, 'view', 2, 'from search results');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('view', '2026-12-14', '2026-12-14 10:24:05+0000', 3268c0fc-b4a4-5dc3-9222-3eccbee62e41, 2, 31, 'Coco', 1, 'from search results');
APPLY BATCH;

-- event 9: adopter 2 – apply – animal 31 (Coco)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (2, '2026-12-14 10:30:12+0000', 71db26f5-8365-5508-8d21-4a81c1882782, 'apply', 31, 'Coco', 1, 'application #5002');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (31, '2026-12-14', '2026-12-14 10:30:12+0000', 71db26f5-8365-5508-8d21-4a81c1882782, 'apply', 2, 'application #5002');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('apply', '2026-12-14', '2026-12-14 10:30:12+0000', 71db26f5-8365-5508-8d21-4a81c1882782, 2, 31, 'Coco', 1, 'application #5002');
APPLY BATCH;

-- event 10: adopter 3 – view – animal 12 (Molly)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (3, '2026-12-14 14:45:51+0000', 47aaa577-6df7-57b1-be2f-8d9d56206bff, 'view', 12, 'Molly', 2, 'from shelter page');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (12, '2026-12-14', '2026-12-14 14:45:51+0000', 47aaa577-6df7-57b1-be2f-8d9d56206bff, 'view', 3, 'from shelter page');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('view', '2026-12-14', '2026-12-14 14:45:51+0000', 47aaa577-6df7-57b1-be2f-8d9d56206bff, 3, 12, 'Molly', 2, 'from shelter page');
APPLY BATCH;

-- event 11: adopter 3 – apply – animal 12 (Molly)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (3, '2026-12-14 14:52:09+0000', 083a6c13-2dc9-5189-ae36-d6fed4a6aa5f, 'apply', 12, 'Molly', 2, 'application #5003');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (12, '2026-12-14', '2026-12-14 14:52:09+0000', 083a6c13-2dc9-5189-ae36-d6fed4a6aa5f, 'apply', 3, 'application #5003');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('apply', '2026-12-14', '2026-12-14 14:52:09+0000', 083a6c13-2dc9-5189-ae36-d6fed4a6aa5f, 3, 12, 'Molly', 2, 'application #5003');
APPLY BATCH;

-- event 12: adopter 4 – view – animal 44 (Jack)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (4, '2026-12-14 16:10:00+0000', 7caf39df-9f4d-58d9-b44e-a2bb656f2393, 'view', 44, 'Jack', 3, 'from search results');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (44, '2026-12-14', '2026-12-14 16:10:00+0000', 7caf39df-9f4d-58d9-b44e-a2bb656f2393, 'view', 4, 'from search results');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('view', '2026-12-14', '2026-12-14 16:10:00+0000', 7caf39df-9f4d-58d9-b44e-a2bb656f2393, 4, 44, 'Jack', 3, 'from search results');
APPLY BATCH;

-- event 13: adopter 4 – apply – animal 44 (Jack)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (4, '2026-12-14 16:18:33+0000', 4e7a0674-84fc-53f4-810b-3796b8be0872, 'apply', 44, 'Jack', 3, 'application #5004');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (44, '2026-12-14', '2026-12-14 16:18:33+0000', 4e7a0674-84fc-53f4-810b-3796b8be0872, 'apply', 4, 'application #5004');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('apply', '2026-12-14', '2026-12-14 16:18:33+0000', 4e7a0674-84fc-53f4-810b-3796b8be0872, 4, 44, 'Jack', 3, 'application #5004');
APPLY BATCH;

-- event 14: adopter 1 – login
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, details)
  VALUES (1, '2026-12-15 08:55:00+0000', e9cfeea5-e188-5064-a825-0bf091cad9eb, 'login', 'web');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, details)
  VALUES ('login', '2026-12-15', '2026-12-15 08:55:00+0000', e9cfeea5-e188-5064-a825-0bf091cad9eb, 1, 'web');
APPLY BATCH;

-- event 15: adopter 1 – view – animal 44 (Jack)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (1, '2026-12-15 08:57:21+0000', 2436cd1d-1a77-5a1b-b66b-e22f9f805b31, 'view', 44, 'Jack', 3, 'from favorites');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (44, '2026-12-15', '2026-12-15 08:57:21+0000', 2436cd1d-1a77-5a1b-b66b-e22f9f805b31, 'view', 1, 'from favorites');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('view', '2026-12-15', '2026-12-15 08:57:21+0000', 2436cd1d-1a77-5a1b-b66b-e22f9f805b31, 1, 44, 'Jack', 3, 'from favorites');
APPLY BATCH;

-- event 16: adopter 5 – view – animal 12 (Molly)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (5, '2026-12-15 11:00:42+0000', 5ebef0ee-7ebb-521e-8437-bf8bfcf24a31, 'view', 12, 'Molly', 2, 'from home page');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (12, '2026-12-15', '2026-12-15 11:00:42+0000', 5ebef0ee-7ebb-521e-8437-bf8bfcf24a31, 'view', 5, 'from home page');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('view', '2026-12-15', '2026-12-15 11:00:42+0000', 5ebef0ee-7ebb-521e-8437-bf8bfcf24a31, 5, 12, 'Molly', 2, 'from home page');
APPLY BATCH;

-- event 17: adopter 5 – apply – animal 44 (Jack)
BEGIN BATCH
  INSERT INTO activity_by_user (user_id, event_time, event_id, event_type, animal_id, animal_name, shelter_id, details)
  VALUES (5, '2026-12-15 11:15:00+0000', c59c3209-a66f-5bcb-b1e5-ba17ad126b5e, 'apply', 44, 'Jack', 3, 'application #5005');
  INSERT INTO animal_activity_by_day (animal_id, event_date, event_time, event_id, event_type, user_id, details)
  VALUES (44, '2026-12-15', '2026-12-15 11:15:00+0000', c59c3209-a66f-5bcb-b1e5-ba17ad126b5e, 'apply', 5, 'application #5005');
  INSERT INTO events_by_type_and_day (event_type, event_date, event_time, event_id, user_id, animal_id, animal_name, shelter_id, details)
  VALUES ('apply', '2026-12-15', '2026-12-15 11:15:00+0000', c59c3209-a66f-5bcb-b1e5-ba17ad126b5e, 5, 44, 'Jack', 3, 'application #5005');
APPLY BATCH;

-- how many rows are in each table now?
SELECT count(*) AS rows_in_activity_by_user FROM activity_by_user;
SELECT count(*) AS rows_in_animal_activity_by_day FROM animal_activity_by_day;
SELECT count(*) AS rows_in_events_by_type_and_day FROM events_by_type_and_day;
