-- SSIS SQL AND EDA
USE ssis_v2;

-- PART 1: CREATE CLEAN TABLES FROM STAGING TABLES
-- 1. Employee - one row per guard
CREATE TABLE Final_Employee AS
SELECT
    employee_id,
    employee_name,
    gender,
    hire_date,
    employment_status,
    skill_level
FROM employee;

-- 2. Site - combine site + contract + client into ONE tablE

CREATE TABLE Final_Site AS
SELECT
    s.site_id,
    s.site_name,
    s.location AS site_location,
    s.site_size,
    s.status AS site_status,
    c.client_id,
    c.client_name,
    c.location AS client_location,
    co.contract_id,
    co.contract_type,
    co.contract_start,
    co.contract_end,
    co.contract_value,
    co.status AS contract_status
FROM site s
LEFT JOIN contract co
    ON s.contract_id = co.contract_id
LEFT JOIN client c
    ON co.client_id = c.client_id;

-- 3. Operations - combine assignment + attendance into ONE table

CREATE TABLE Final_Operations AS
SELECT
    a.assignment_id,
    a.assignment_date,
    a.employee_id,
    a.site_id,
    a.shift_type,
    att.attendance_id,
    att.attendance_status
FROM employee_assignment a
LEFT JOIN attendance att
    ON a.assignment_id = att.assignment_id;

-- 4. Incident - clean the messy text date into a real date

CREATE TABLE Final_Incident AS
SELECT
    i.`File Number` AS incident_id,
    i.`Date of Report` AS report_date,
    i.incident_date_time AS incident_raw,
    CASE
        WHEN i.incident_date_time IS NULL THEN NULL
        WHEN TRIM(i.incident_date_time) = '' THEN NULL
        ELSE STR_TO_DATE(SUBSTRING_INDEX(i.incident_date_time, ' - ', 1), '%m/%d/%Y %H:%i')
    END AS incident_start,
    CASE
        WHEN i.incident_date_time IS NULL THEN NULL
        WHEN TRIM(i.incident_date_time) = '' THEN NULL
        ELSE DATE(STR_TO_DATE(SUBSTRING_INDEX(i.incident_date_time, ' - ', 1), '%m/%d/%Y %H:%i'))
    END AS incident_date,
    i.incident_type,
    i.`Reporting Area` AS reporting_area,
    i.neighborhood,
    i.location AS incident_location
FROM incident_df i;

-- PART 2: RENAME TO GOOD NAMES + DROP STAGING TABLES

DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS employee_assignment;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS employee_df;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS contract;
DROP TABLE IF EXISTS site;
DROP TABLE IF EXISTS site_df;
DROP TABLE IF EXISTS incident_df;

RENAME TABLE Final_Employee TO Employee;
RENAME TABLE Final_Site TO Site;
RENAME TABLE Final_Operations TO Operations;
RENAME TABLE Final_Incident TO Incident;

-- PART 3: LOCATIONS - DISTRIBUTE TO 48 STATES, UNEQUAL

-- Add new location columns
ALTER TABLE Incident ADD COLUMN State_Code VARCHAR(10);
ALTER TABLE Incident ADD COLUMN City VARCHAR(100);
ALTER TABLE Incident ADD COLUMN Street_Area VARCHAR(255);
ALTER TABLE Site ADD COLUMN State_Code VARCHAR(10);
ALTER TABLE Site ADD COLUMN City VARCHAR(100);
ALTER TABLE Site ADD COLUMN Site_Clean_Name VARCHAR(255);

-- Incident: State
UPDATE Incident SET State_Code = CASE
  WHEN MOD(CRC32(incident_id), 100) < 15 THEN 'TX'
  WHEN MOD(CRC32(incident_id), 100) < 27 THEN 'CA'
  WHEN MOD(CRC32(incident_id), 100) < 36 THEN 'FL'
  WHEN MOD(CRC32(incident_id), 100) < 44 THEN 'NY'
  WHEN MOD(CRC32(incident_id), 100) < 49 THEN 'PA'
  WHEN MOD(CRC32(incident_id), 100) < 53 THEN 'OH'
  WHEN MOD(CRC32(incident_id), 100) < 57 THEN 'GA'
  WHEN MOD(CRC32(incident_id), 100) < 61 THEN 'NC'
  WHEN MOD(CRC32(incident_id), 100) < 64 THEN 'IL'
  WHEN MOD(CRC32(incident_id), 100) < 67 THEN 'MI'
  WHEN MOD(CRC32(incident_id), 100) < 70 THEN 'NJ'
  WHEN MOD(CRC32(incident_id), 100) < 73 THEN 'VA'
  WHEN MOD(CRC32(incident_id), 100) < 76 THEN 'WA'
  WHEN MOD(CRC32(incident_id), 100) < 79 THEN 'AZ'
  WHEN MOD(CRC32(incident_id), 100) < 81 THEN 'MA'
  WHEN MOD(CRC32(incident_id), 100) < 83 THEN 'TN'
  WHEN MOD(CRC32(incident_id), 100) < 85 THEN 'IN'
  WHEN MOD(CRC32(incident_id), 100) < 87 THEN 'MO'
  WHEN MOD(CRC32(incident_id), 100) < 89 THEN 'MD'
  WHEN MOD(CRC32(incident_id), 100) < 90 THEN 'WI'
  WHEN MOD(CRC32(incident_id), 100) < 91 THEN 'CO'
  WHEN MOD(CRC32(incident_id), 100) < 92 THEN 'MN'
  WHEN MOD(CRC32(incident_id), 100) < 93 THEN 'SC'
  WHEN MOD(CRC32(incident_id), 100) < 94 THEN 'AL'
  WHEN MOD(CRC32(incident_id), 100) < 95 THEN 'LA'
  WHEN MOD(CRC32(incident_id), 100) < 96 THEN 'KY'
  WHEN MOD(CRC32(incident_id), 100) < 97 THEN 'OR'
  WHEN MOD(CRC32(incident_id), 100) < 98 THEN 'OK'
  ELSE 'CT'
END;

-- Incident: City from State
UPDATE Incident SET City = CASE State_Code
  WHEN 'TX' THEN 'Houston' WHEN 'CA' THEN 'Los Angeles' WHEN 'FL' THEN 'Miami'
  WHEN 'NY' THEN 'New York' WHEN 'PA' THEN 'Philadelphia' WHEN 'OH' THEN 'Columbus'
  WHEN 'GA' THEN 'Atlanta' WHEN 'NC' THEN 'Charlotte' WHEN 'IL' THEN 'Chicago'
  WHEN 'MI' THEN 'Detroit' WHEN 'NJ' THEN 'Newark' WHEN 'VA' THEN 'Virginia Beach'
  WHEN 'WA' THEN 'Seattle' WHEN 'AZ' THEN 'Phoenix' WHEN 'MA' THEN 'Boston'
  WHEN 'TN' THEN 'Nashville' WHEN 'IN' THEN 'Indianapolis' WHEN 'MO' THEN 'Kansas City'
  WHEN 'MD' THEN 'Baltimore' WHEN 'WI' THEN 'Milwaukee' WHEN 'CO' THEN 'Denver'
  WHEN 'MN' THEN 'Minneapolis' WHEN 'SC' THEN 'Charleston' WHEN 'AL' THEN 'Birmingham'
  WHEN 'LA' THEN 'New Orleans' WHEN 'KY' THEN 'Louisville' WHEN 'OR' THEN 'Portland'
  WHEN 'OK' THEN 'Oklahoma City' WHEN 'CT' THEN 'Hartford'
  ELSE 'Houston' END;

-- Site: State - same distribution, using site_id
UPDATE Site SET State_Code = CASE
  WHEN MOD(CRC32(site_id), 100) < 15 THEN 'TX'
  WHEN MOD(CRC32(site_id), 100) < 27 THEN 'CA'
  WHEN MOD(CRC32(site_id), 100) < 36 THEN 'FL'
  WHEN MOD(CRC32(site_id), 100) < 44 THEN 'NY'
  WHEN MOD(CRC32(site_id), 100) < 49 THEN 'PA'
  WHEN MOD(CRC32(site_id), 100) < 53 THEN 'OH'
  WHEN MOD(CRC32(site_id), 100) < 57 THEN 'GA'
  WHEN MOD(CRC32(site_id), 100) < 61 THEN 'NC'
  WHEN MOD(CRC32(site_id), 100) < 64 THEN 'IL'
  WHEN MOD(CRC32(site_id), 100) < 67 THEN 'MI'
  WHEN MOD(CRC32(site_id), 100) < 70 THEN 'NJ'
  WHEN MOD(CRC32(site_id), 100) < 73 THEN 'VA'
  WHEN MOD(CRC32(site_id), 100) < 76 THEN 'WA'
  WHEN MOD(CRC32(site_id), 100) < 79 THEN 'AZ'
  WHEN MOD(CRC32(site_id), 100) < 81 THEN 'MA'
  WHEN MOD(CRC32(site_id), 100) < 83 THEN 'TN'
  WHEN MOD(CRC32(site_id), 100) < 85 THEN 'IN'
  WHEN MOD(CRC32(site_id), 100) < 87 THEN 'MO'
  WHEN MOD(CRC32(site_id), 100) < 89 THEN 'MD'
  WHEN MOD(CRC32(site_id), 100) < 90 THEN 'WI'
  WHEN MOD(CRC32(site_id), 100) < 91 THEN 'CO'
  WHEN MOD(CRC32(site_id), 100) < 92 THEN 'MN'
  WHEN MOD(CRC32(site_id), 100) < 93 THEN 'SC'
  WHEN MOD(CRC32(site_id), 100) < 94 THEN 'AL'
  WHEN MOD(CRC32(site_id), 100) < 95 THEN 'LA'
  WHEN MOD(CRC32(site_id), 100) < 96 THEN 'KY'
  WHEN MOD(CRC32(site_id), 100) < 97 THEN 'OR'
  WHEN MOD(CRC32(site_id), 100) < 98 THEN 'OK'
  ELSE 'CT'
END;

-- Site: City from State
UPDATE Site SET City = CASE State_Code
  WHEN 'TX' THEN 'Houston' WHEN 'CA' THEN 'Los Angeles' WHEN 'FL' THEN 'Miami'
  WHEN 'NY' THEN 'New York' WHEN 'PA' THEN 'Philadelphia' WHEN 'OH' THEN 'Columbus'
  WHEN 'GA' THEN 'Atlanta' WHEN 'NC' THEN 'Charlotte' WHEN 'IL' THEN 'Chicago'
  WHEN 'MI' THEN 'Detroit' WHEN 'NJ' THEN 'Newark' WHEN 'VA' THEN 'Virginia Beach'
  WHEN 'WA' THEN 'Seattle' WHEN 'AZ' THEN 'Phoenix' WHEN 'MA' THEN 'Boston'
  WHEN 'TN' THEN 'Nashville' WHEN 'IN' THEN 'Indianapolis' WHEN 'MO' THEN 'Kansas City'
  WHEN 'MD' THEN 'Baltimore' WHEN 'WI' THEN 'Milwaukee' WHEN 'CO' THEN 'Denver'
  WHEN 'MN' THEN 'Minneapolis' WHEN 'SC' THEN 'Charleston' WHEN 'AL' THEN 'Birmingham'
  WHEN 'LA' THEN 'New Orleans' WHEN 'KY' THEN 'Louisville' WHEN 'OR' THEN 'Portland'
 