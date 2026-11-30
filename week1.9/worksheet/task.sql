.headers on
.mode column

SELECT count(*) AS cardinality FROM stations;
.schema members

.tables

SELECT * FROM stations WHERE name = 'Hyde Park Corner';

SELECT year_added FROM bikes WHERE bike_id = 27;

SELECT count(*) FROM stations WHERE capacity > 16;