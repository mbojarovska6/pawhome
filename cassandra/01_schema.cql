-- PawHome – Task 6: keyspace and tables for USER ACTIVITY (events in the web app)
-- Query-first modelling: we first chose 3 questions, then made ONE TABLE PER QUESTION.
--
--   Q1  "Show the latest activity of one adopter (newest first)."
--       -> activity_by_user         partition key: user_id
--   Q2  "What happened with one animal on a given day (views, favourites, applications)?"
--       -> animal_activity_by_day   partition key: (animal_id, event_date)
--   Q3  "All events of one type on a given day, e.g. all adoption applications today."
--       -> events_by_type_and_day   partition key: (event_type, event_date)
--
-- In every table the clustering columns (event_time DESC, event_id) sort the rows
-- inside a partition from newest to oldest; event_id makes every row unique.

-- Keyspace = the "database". NetworkTopologyStrategy: 2 copies (replicas) of every row
-- in data center dc1 (the name comes from CASSANDRA_DC in docker-compose.yml).
CREATE KEYSPACE IF NOT EXISTS pawhome_events
  WITH replication = {'class': 'NetworkTopologyStrategy', 'dc1': 2};

USE pawhome_events;

-- Q1: latest activity of one adopter
CREATE TABLE IF NOT EXISTS activity_by_user (
    user_id      int,          -- adopter id (adopters.id in PostgreSQL)
    event_time   timestamp,
    event_id     uuid,
    event_type   text,         -- login, search, view, favorite, apply
    animal_id    int,
    animal_name  text,
    shelter_id   int,
    details      text,
    PRIMARY KEY ((user_id), event_time, event_id)
) WITH CLUSTERING ORDER BY (event_time DESC, event_id ASC)
  AND comment = 'Q1: latest activity of one adopter, newest first';

-- Q2: everything that happened with one animal on one day
CREATE TABLE IF NOT EXISTS animal_activity_by_day (
    animal_id    int,
    event_date   date,
    event_time   timestamp,
    event_id     uuid,
    event_type   text,
    user_id      int,
    details      text,
    PRIMARY KEY ((animal_id, event_date), event_time, event_id)
) WITH CLUSTERING ORDER BY (event_time DESC, event_id ASC)
  AND comment = 'Q2: activity on one animal on one day, newest first';

-- Q3: all events of one type on one day
CREATE TABLE IF NOT EXISTS events_by_type_and_day (
    event_type   text,
    event_date   date,
    event_time   timestamp,
    event_id     uuid,
    user_id      int,
    animal_id    int,
    animal_name  text,
    shelter_id   int,
    details      text,
    PRIMARY KEY ((event_type, event_date), event_time, event_id)
) WITH CLUSTERING ORDER BY (event_time DESC, event_id ASC)
  AND comment = 'Q3: all events of one type on one day, newest first';

DESCRIBE TABLES;
