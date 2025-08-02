-- Crimes Table
CREATE TABLE "crimes" (
  "crime_id" SERIAL PRIMARY KEY,
  "title" TEXT,
  "description" TEXT,
  "date" DATE,
  "location_id" INT,
  "officer_id" INT,
  "status_id" INT
);
-- Locations Tables
CREATE TABLE "locations" (
  "location_id" SERIAL PRIMARY KEY,
  "area" TEXT,
  "city" TEXT,
  "coordinates" TEXT
);
-- Case Table
CREATE TABLE "case_status" (
  "status_id" SERIAL PRIMARY KEY,
  "status_name" TEXT
);
-- Officers Tables
CREATE TABLE "officers" (
  "officer_id" SERIAL PRIMARY KEY,
  "name" TEXT,
  "rank" TEXT,
  "station" TEXT
);
-- Victims Table
CREATE TABLE "victims" (
  "victim_id" SERIAL PRIMARY KEY,
  "name" TEXT,
  "age" INT,
  "gender" TEXT,
  "crime_id" INT
);
-- Criminals Table
CREATE TABLE "criminals" (
  "criminal_id" SERIAL PRIMARY KEY,
  "name" TEXT,
  "age" INT,
  "gender" TEXT,
  "crime_id" INT
);
-- Fir Reports Table
CREATE TABLE "fir_reports" (
  "fir_id" SERIAL PRIMARY KEY,
  "crime_id" INT,
  "filed_date" DATE,
  "fir_details" TEXT
);
-- Witness Table
CREATE TABLE "witnesses" (
  "witness_id" SERIAL PRIMARY KEY,
  "name" TEXT,
  "contact" TEXT,
  "crime_id" INT
);






