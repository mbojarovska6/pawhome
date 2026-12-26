-- PawHome – Task 6: test the data model with CQL
USE pawhome_events;

-- ---------------------------------------------------------------------------
-- 1) Structure of all three tables
-- ---------------------------------------------------------------------------
DESCRIBE KEYSPACE pawhome_events;
DESCRIBE TABLE activity_by_user;
DESCRIBE TABLE animal_activity_by_day;
DESCRIBE TABLE events_by_type_and_day;

-- ---------------------------------------------------------------------------
-- 2) Q1 – activity_by_user
-- ---------------------------------------------------------------------------
-- SUPPORTED: the partition key (user_id) is given -> Cassandra goes straight to
-- one partition; rows come out already sorted newest first (clustering order).
SELECT event_time, event_type, animal_name, details
FROM activity_by_user
WHERE user_id = 1
LIMIT 10;

-- SUPPORTED too: a range on the first clustering column inside the partition
SELECT event_time, event_type, animal_name
FROM activity_by_user
WHERE user_id = 1 AND event_time >= '2026-12-15 00:00:00+0000';

-- NOT SUPPORTED: event_type is not part of the primary key -> Cassandra would
-- have to read every partition on every node. It refuses (InvalidRequest ... ALLOW FILTERING).
SELECT * FROM activity_by_user WHERE event_type = 'apply';

-- ---------------------------------------------------------------------------
-- 3) Q2 – animal_activity_by_day
-- ---------------------------------------------------------------------------
-- SUPPORTED: the whole partition key (animal_id AND event_date) is given
SELECT event_time, event_type, user_id, details
FROM animal_activity_by_day
WHERE animal_id = 12 AND event_date = '2026-12-14';

-- NOT SUPPORTED: filtering on user_id (a normal column) without the partition key
SELECT * FROM animal_activity_by_day WHERE user_id = 1;

-- ---------------------------------------------------------------------------
-- 4) Q3 – events_by_type_and_day
-- ---------------------------------------------------------------------------
-- SUPPORTED: all adoption applications on 14 Dec 2026, newest first
SELECT event_time, user_id, animal_name, shelter_id, details
FROM events_by_type_and_day
WHERE event_type = 'apply' AND event_date = '2026-12-14';

-- NOT SUPPORTED: shelter_id is not in the primary key
SELECT * FROM events_by_type_and_day WHERE shelter_id = 2;

-- ---------------------------------------------------------------------------
-- 5) Only for comparison: the same "forbidden" query WITH ALLOW FILTERING runs,
--    but it scans the whole table on all nodes (slow on big data -> avoid).
-- ---------------------------------------------------------------------------
SELECT event_type, event_date, user_id, animal_name
FROM events_by_type_and_day WHERE shelter_id = 2 ALLOW FILTERING;

-- ---------------------------------------------------------------------------
-- 6) Consistency level of the current session
-- ---------------------------------------------------------------------------
-- shows the current level (default in cqlsh: ONE)
CONSISTENCY;
-- with RF = 2 a quorum is 2 replicas: both copies must answer
CONSISTENCY QUORUM;
SELECT count(*) FROM activity_by_user WHERE user_id = 1;
CONSISTENCY;
-- back to the default
CONSISTENCY ONE;
