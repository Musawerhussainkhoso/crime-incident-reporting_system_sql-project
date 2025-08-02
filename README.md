# Crime Incident Reporting & Analysis System
A PostgreSQL-based database project designed to record, manage, and analyze crime incidents across multiple cities. This system supports law enforcement in 
tracking data efficiently and provides a foundation for crime analytics. Ideal for showcasing SQL, data modeling, and relational database design skills in a professional 
portfolio or resume.

---

## Developed By

**Musawer Hussain**  
SQL Developer | Data Analyst   
Email: musawerhussain10@gmail.com
GitHub: [Musawerhussainkhoso](https://github.com/Musawerhussainkhoso)  
Country: Pakistan  

---

## Project Objectives

- Provide a structured schema to store crime-related data.
- Enable relational queries for law enforcement reporting.
- Facilitate advanced data analysis through SQL and Excel dashboards.
- Help track FIRs, case progress, officers, and witnesses.


## Project Summary

This system allows tracking of:
- Crime reports
- Officers in charge
- Victims and suspects
- Locations of incidents
- FIRs and case status

It demonstrates proper normalization, relational integrity, and real-world application of SQL.

---

## Database Schema Overview

**Tables in the System:**

| Table Name     | Description                                      |
|----------------|--------------------------------------------------|
| `crimes`       | Records all crime incidents                      |
| `locations`    | Stores area and city data                        |
| `case_status`  | Tracks the current case status                   |
| `officers`     | Details of officers assigned to cases            |
| `victims`      | Information about victims                        |
| `criminals`    | Information about criminals                      |
| `fir_reports`  | Official FIR data per case                       |
| `witnesses`    | Witnesses related to crime cases                 |

---

## Relationships Summary

- Each **crime** links to a **location**, **status**, and an **officer**
- A **crime** may have one or more **victims**, **criminals**, and **witnesses**
- Each **crime** can optionally have an **FIR report**

---

## Sample Data Inserted

Each table contains 5 rows of realistic entries (totaling over 40+ rows) to simulate a working environment. Names, cities, and scenarios are inspired by real-world 
formats for presentation value.


