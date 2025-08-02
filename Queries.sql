-- Basic SQL Queries
-- 1: List all crimes
SELECT * FROM "crimes";

-- 2: Find all officers stationed in Karachi
SELECT * FROM "officers"
WHERE "station" ILIKE '%Karachi%';

-- 3: Show victims of a specific crime (e.g., crime_id = 1)
SELECT "name", "age", "gender" FROM "victims"
WHERE "crime_id" = 1;

-- 4: List all FIRs filed after Jan 1, 2023
SELECT * FROM "fir_reports"
WHERE "filed_date" > '2023-01-01';

-- 5: Get the names of all female criminals
SELECT "name" FROM "criminals"
WHERE "gender" = 'Female';

-- Advanced Professional Queries
--1: Get number of crimes per city
SELECT "city", COUNT("crimes"."crime_id") AS "crime_count"
FROM "crimes"
JOIN "locations" ON "crimes"."location_id" = "locations"."location_id"
GROUP BY "city"
ORDER BY "crime_count" DESC;

-- 2: Find crimes handled by 'Inspector' ranked officers
SELECT "crimes"."title", "officers"."name", "officers"."rank"
FROM "crimes"
JOIN "officers" ON "crimes"."officer_id" = "officers"."officer_id"
WHERE "officers"."rank" = 'Inspector';

-- 3: Get a list of crimes with victim and criminal names
SELECT "crimes"."title", "victims"."name" AS "victim", "criminals"."name" AS "criminal"
FROM "crimes"
JOIN "victims" ON "crimes"."crime_id" = "victims"."crime_id"
JOIN "criminals" ON "crimes"."crime_id" = "criminals"."crime_id";

-- 4: Count of crimes by status (Pending, Closed, etc.)
SELECT "case_status"."status_name", COUNT("crimes"."crime_id") AS "total_crimes"
FROM "crimes"
JOIN "case_status" ON "crimes"."status_id" = "case_status"."status_id"
GROUP BY "case_status"."status_name";

-- 5: Top 3 areas with most reported crimes
SELECT "area", COUNT("crimes"."crime_id") AS "crime_count"
FROM "crimes"
JOIN "locations" ON "crimes"."location_id" = "locations"."location_id"
GROUP BY "area"
ORDER BY "crime_count" DESC
LIMIT 3;

-- 6: Crimes that have witnesses with contact details
SELECT "crimes"."title", "witnesses"."name", "witnesses"."contact"
FROM "crimes"
JOIN "witnesses" ON "crimes"."crime_id" = "witnesses"."crime_id";

-- 7: Crimes without FIR reports
SELECT "crime_id", "title"
FROM "crimes"
WHERE "crime_id" NOT IN (
  SELECT "crime_id" FROM "fir_reports"
);

-- 8: Officer-wise crime handling count
SELECT "officers"."name", COUNT("crimes"."crime_id") AS "cases_handled"
FROM "crimes"
JOIN "officers" ON "crimes"."officer_id" = "officers"."officer_id"
GROUP BY "officers"."name"
ORDER BY "cases_handled" DESC;

-- 9: Show detailed crime report with title, area, city, officer, status
SELECT 
  "crimes"."title", 
  "locations"."area", 
  "locations"."city", 
  "officers"."name" AS "officer", 
  "case_status"."status_name" AS "status"
FROM "crimes"
JOIN "locations" ON "crimes"."location_id" = "locations"."location_id"
JOIN "officers" ON "crimes"."officer_id" = "officers"."officer_id"
JOIN "case_status" ON "crimes"."status_id" = "case_status"."status_id";












