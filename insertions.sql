INSERT INTO "locations" ("location_id", "area", "city", "coordinates") VALUES
  (1, 'Gulshan-e-Iqbal', 'Karachi', '24.8615,67.0099'),
  (2, 'Model Town', 'Lahore', '31.5204,74.3587'),
  (3, 'Saddar', 'Rawalpindi', '33.6007,73.0679'),
  (4, 'Shalimar', 'Lahore', '31.5820,74.3292'),
  (5, 'Nazimabad', 'Karachi', '24.9135,67.0462');

INSERT INTO "case_status" ("status_id", "status_name") VALUES
  (1, 'Pending'),
  (2, 'Under Investigation'),
  (3, 'Closed'),
  (4, 'Solved'),
  (5, 'Dismissed');

INSERT INTO "officers" ("officer_id", "name", "rank", "station") VALUES
  (1, 'Asif Ali', 'Inspector', 'Karachi Central'),
  (2, 'Umar Khan', 'Constable', 'Lahore Cantt'),
  (3, 'Zahid Raza', 'Superintendent', 'Islamabad HQ'),
  (4, 'Razia Malik', 'Sub Inspector', 'Multan City'),
  (5, 'Tariq Jameel', 'Inspector', 'Quetta Sadar');

INSERT INTO "crimes" ("crime_id", "title", "description", "date", "location_id", "officer_id", "status_id") VALUES
  (1, 'Robbery', 'Armed robbery at a local shop', '2023-06-12', 1, 1, 2),
  (2, 'Fraud', 'Bank account hacked and funds stolen', '2023-02-18', 2, 3, 1),
  (3, 'Assault', 'Physical assault in parking area', '2022-11-25', 3, 2, 3),
  (4, 'Homicide', 'Murder reported near Gulshan block 7', '2024-01-05', 1, 5, 2),
  (5, 'Burglary', 'House break-in during night', '2023-08-09', 4, 4, 4);
  
INSERT INTO "victims" ("victim_id", "name", "age", "gender", "crime_id") VALUES
  (1, 'Ali Raza', 34, 'Male', 1),
  (2, 'Nida Kamal', 29, 'Female', 2),
  (3, 'Hassan Mehmood', 41, 'Male', 3),
  (4, 'Fatima Shah', 26, 'Female', 4),
  (5, 'Jawad Iqbal', 38, 'Male', 5);

INSERT INTO "criminals" ("criminal_id", "name", "age", "gender", "crime_id") VALUES
  (1, 'Shoaib Baloch', 27, 'Male', 1),
  (2, 'Rehan Ali', 32, 'Male', 2),
  (3, 'Maria Gill', 22, 'Female', 3),
  (4, 'Usman Khalid', 40, 'Male', 4),
  (5, 'Sana Sheikh', 30, 'Female', 5);

INSERT INTO "fir_reports" ("fir_id", "crime_id", "filed_date", "fir_details") VALUES
  (1, 1, '2023-06-13', 'Robbery reported with CCTV evidence'),
  (2, 2, '2023-02-20', 'Victim claims account breach'),
  (3, 3, '2022-11-26', 'Medical report attached with complaint'),
  (4, 4, '2024-01-06', 'Witness confirmed identity of attacker'),
  (5, 5, '2023-08-10', 'Burglary tools found at scene');
  
INSERT INTO "witnesses" ("witness_id", "name", "contact", "crime_id") VALUES
  (1, 'Imran Qureshi', '0300-4567890', 1),
  (2, 'Mehak Javed', '0321-9876543', 2),
  (3, 'Kamran Butt', '0345-1234567', 3),
  (4, 'Saeed Anwar', '0312-1122334', 4),
  (5, 'Shazia Memon', '0333-4455667', 5);
  

  
