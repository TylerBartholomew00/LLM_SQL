-- Video used for basically all this stuff (Really good)
-- https://www.youtube.com/watch?v=qw--VYLpxG4

DROP TABLE Loan;
DROP TABLE Location;
DROP TABLE Agency_type;
DROP TABLE Loan_Type;
DROP TABLE Property_type;
DROP TABLE Loan_purpose;
DROP TABLE Owner_occupancy;
DROP TABLE Preapproval;
DROP TABLE Action_taken;
DROP TABLE Msamd;
DROP TABLE State;
DROP TABLE County;
DROP TABLE Applicant_ethnicity;
DROP TABLE Co_applicant_ethnicity;
DROP TABLE Applicant_sex;
DROP TABLE Co_applicant_sex;
DROP TABLE Purchaser_type;
DROP TABLE Hoepa_status;
DROP TABLE Lien_status;
DROP TABLE Edit_status;
DROP TABLE Applicant_race;
DROP TABLE CoApplicant_race;
DROP TABLE Race;
DROP TABLE Denial CASCADE;
DROP TABLE Loan_denial;

-- Step 1: create Loan table
CREATE TABLE Loan (
    loan_id INTEGER PRIMARY KEY NOT NULL,
    respondent_id TEXT NOT NULL, -- foreign key
    as_of_year NUMERIC,
    agency_code NUMERIC, 
    loan_type NUMERIC, 
    property_type NUMERIC, 
    loan_purpose NUMERIC, 
    owner_occupancy NUMERIC,
    loan_amount_000s NUMERIC, 
    preapproval NUMERIC, 
    action_taken NUMERIC, 
    co_applicant_ethnicity NUMERIC, 
    co_applicant_sex NUMERIC, 
    purchaser_type NUMERIC, -- may go into respondent
    Rate_spread TEXT, -- needs to be Text of output csv is incorrect
    hoepa_status NUMERIC, 
    lien_status NUMERIC, 
    edit_status NUMERIC,
    sequence_number NUMERIC, 
    application_date_indicator NUMERIC,
    Applicant_income_000s NUMERIC, 
    applicant_ethnicity NUMERIC, 
    applicant_sex NUMERIC,
    location_id INTEGER
);

-- create Application table
CREATE TABLE Location (
    state_code NUMERIC,
    census_tract_number TEXT NOT NULL,
    msamd NUMERIC,
    population NUMERIC,
    minority_population NUMERIC,
    hud_median_family_income NUMERIC,
    number_of_owner_occupied_units NUMERIC,
    number_of_1_to_4_family_units NUMERIC,
    county_code NUMERIC,
    Tract_to_msamd_income NUMERIC
);

-- All the helper tables
CREATE TABLE Agency_type(agency_code NUMERIC PRIMARY KEY, agency_abbr TEXT,  agency_name TEXT);
CREATE TABLE Loan_Type(loan_type NUMERIC PRIMARY KEY, loan_type_name TEXT);
CREATE TABLE Property_type(property_type NUMERIC PRIMARY KEY,property_type_name TEXT);
CREATE TABLE Loan_purpose(loan_purpose NUMERIC PRIMARY KEY, loan_purpose_name TEXT);
CREATE TABLE Owner_occupancy(owner_occupancy NUMERIC PRIMARY KEY, owner_occupancy_name TEXT);
CREATE TABLE Preapproval(preapproval NUMERIC PRIMARY KEY, preapproval_name TEXT);
CREATE TABLE Action_taken(action_taken NUMERIC PRIMARY KEY, action_taken_name TEXT);
CREATE TABLE Msamd(msamd NUMERIC PRIMARY KEY, msamd_name TEXT);
CREATE TABLE State(state_code NUMERIC PRIMARY KEY, state_abbr TEXT, state_name TEXT);
CREATE TABLE County(county_code NUMERIC PRIMARY KEY, county_name TEXT);
CREATE TABLE Applicant_ethnicity(applicant_ethnicity NUMERIC PRIMARY KEY, applicant_ethnicity_name TEXT);
CREATE TABLE Co_applicant_ethnicity(co_applicant_ethnicity NUMERIC PRIMARY KEY, co_applicant_ethnicity_name TEXT);
CREATE TABLE Applicant_sex(applicant_sex NUMERIC PRIMARY KEY, applicant_sex_name TEXT);
CREATE TABLE Co_applicant_sex(co_applicant_sex NUMERIC PRIMARY KEY, co_applicant_sex_name TEXT);
CREATE TABLE Purchaser_type(purchaser_type NUMERIC PRIMARY KEY, purchaser_type_name TEXT);
CREATE TABLE Hoepa_status(hoepa_status NUMERIC PRIMARY KEY, hoepa_status_name TEXT);
CREATE TABLE Lien_status(lien_status NUMERIC PRIMARY KEY, lien_status_name TEXT);
CREATE TABLE Edit_status(edit_status NUMERIC PRIMARY KEY, edit_status_name TEXT);

Create Table Applicant_race(loan_id INTEGER, race_id NUMERIC, race_number NUMERIC, PRIMARY KEY (loan_id, race_number)); -- race_number = 1,2,3,4,5
Create Table CoApplicant_race(loan_id INTEGER, race_id NUMERIC, race_number NUMERIC, PRIMARY KEY (loan_id, race_number));
Create Table Race(race_id NUMERIC PRIMARY KEY, race_name TEXT);

Create Table Loan_denial(loan_id INTEGER, denial_id NUMERIC, denial_reason_number NUMERIC, PRIMARY KEY (loan_id, denial_reason_number));
Create Table Denial(denial_id NUMERIC PRIMARY KEY, denial_name TEXT);


-- Step 2: insert data into tables

-- Insert data into table
INSERT INTO Agency_type(agency_code, agency_abbr, agency_name)
SELECT DISTINCT
    NULLIF (agency_code, '')::NUMERIC,
    agency_abbr,
    agency_name
FROM Preliminary;

INSERT INTO Loan_Type(loan_type, loan_type_name)
SELECT DISTINCT
    NULLIF (loan_type, '')::NUMERIC,
    loan_type_name
FROM Preliminary;

INSERT INTO Property_type(property_type, property_type_name)
SELECT DISTINCT
    NULLIF (property_type, '')::NUMERIC,
    property_type_name
FROM Preliminary;

INSERT INTO Loan_purpose(loan_purpose, loan_purpose_name)
SELECT DISTINCT
    NULLIF (loan_purpose, '')::NUMERIC,
    loan_purpose_name
FROM Preliminary;

INSERT INTO Owner_occupancy(owner_occupancy, owner_occupancy_name)
SELECT DISTINCT
    NULLIF (owner_occupancy, '')::NUMERIC,
    owner_occupancy_name
FROM Preliminary;

INSERT INTO Preapproval(preapproval, preapproval_name)
SELECT DISTINCT
    NULLIF (preapproval, '')::NUMERIC,
    preapproval_name
FROM Preliminary;

INSERT INTO Action_taken(action_taken, action_taken_name)
SELECT DISTINCT
    NULLIF (action_taken, '')::NUMERIC,
    action_taken_name
FROM Preliminary;

INSERT INTO Msamd(msamd, msamd_name)
SELECT DISTINCT
    NULLIF (p.msamd, '')::NUMERIC,
    p.msamd_name
FROM Preliminary p
WHERE NOT p.msamd = '';

INSERT INTO State(state_code, state_abbr, state_name)
SELECT DISTINCT
    NULLIF (state_code, '')::NUMERIC,
    state_abbr,
    state_name
FROM Preliminary;

INSERT INTO County(county_code, county_name)
SELECT DISTINCT
    NULLIF (p.county_code, '')::NUMERIC,
    p.county_name
FROM Preliminary p
WHERE NOT p.county_code = '';

INSERT INTO Applicant_ethnicity(applicant_ethnicity, applicant_ethnicity_name)
SELECT DISTINCT
    NULLIF (applicant_ethnicity, '')::NUMERIC,
    applicant_ethnicity_name
FROM Preliminary;

INSERT INTO Co_applicant_ethnicity(co_applicant_ethnicity, co_applicant_ethnicity_name)
SELECT DISTINCT
    NULLIF (co_applicant_ethnicity, '')::NUMERIC,
    co_applicant_ethnicity_name
FROM Preliminary;

INSERT INTO Applicant_sex(applicant_sex, applicant_sex_name)
SELECT DISTINCT
    NULLIF (applicant_sex, '')::NUMERIC,
    applicant_sex_name
FROM Preliminary;

INSERT INTO Co_applicant_sex(co_applicant_sex, co_applicant_sex_name)
SELECT DISTINCT
    NULLIF (co_applicant_sex, '')::NUMERIC,
    co_applicant_sex_name
FROM Preliminary;

INSERT INTO Purchaser_type(purchaser_type, purchaser_type_name)
SELECT DISTINCT
    NULLIF (purchaser_type, '')::NUMERIC,
    purchaser_type_name
FROM Preliminary;

INSERT INTO Hoepa_status(hoepa_status, hoepa_status_name)
SELECT DISTINCT
    NULLIF (hoepa_status, '')::NUMERIC,
    hoepa_status_name
FROM Preliminary;

INSERT INTO Lien_status(lien_status, lien_status_name)
SELECT DISTINCT
    NULLIF (lien_status, '')::NUMERIC,
    lien_status_name
FROM Preliminary;

INSERT INTO Edit_status(edit_status, edit_status_name)
SELECT DISTINCT
    NULLIF (edit_status, '')::NUMERIC,
    edit_status_name
FROM Preliminary p
WHERE NOT p.edit_status = '';

-- Used Co-applicant race because race 8 is "No co-applicant"
INSERT INTO Race(race_id, race_name)
SELECT DISTINCT
    NULLIF (co_applicant_race_1, '')::NUMERIC,
    co_applicant_race_name_1
FROM Preliminary;

-- Applicant_race -----------------------------------------------

INSERT INTO Applicant_race(loan_id, race_id, race_number)
SELECT DISTINCT
    loan_id,
    NULLIF (applicant_race_1, '')::NUMERIC,
    1 AS race_number
FROM Preliminary;

INSERT INTO Applicant_race(loan_id, race_id, race_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.applicant_race_2, '')::NUMERIC,
    2 AS race_number
FROM Preliminary p
WHERE NOT p.applicant_race_2 = '';

INSERT INTO Applicant_race(loan_id, race_id, race_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.applicant_race_3, '')::NUMERIC,
    3 AS race_number
FROM Preliminary p
WHERE NOT p.applicant_race_3 = '';

INSERT INTO Applicant_race(loan_id, race_id, race_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.applicant_race_4, '')::NUMERIC,
    4 AS race_number
FROM Preliminary p
WHERE NOT p.applicant_race_4 = '';

INSERT INTO Applicant_race(loan_id, race_id, race_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.applicant_race_5, '')::NUMERIC,
    5 AS race_number
FROM Preliminary p
WHERE NOT p.applicant_race_5 = '';
-- Applicant_race ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

INSERT INTO CoApplicant_race(loan_id, race_id, race_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.co_applicant_race_1, '')::NUMERIC,
    1 AS race_number
FROM Preliminary p
WHERE NOT p.co_applicant_race_1 = '';

INSERT INTO CoApplicant_race(loan_id, race_id, race_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.co_applicant_race_2, '')::NUMERIC,
    2 AS race_number
FROM Preliminary p
WHERE NOT p.co_applicant_race_2 = '';

INSERT INTO CoApplicant_race(loan_id, race_id, race_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.co_applicant_race_3, '')::NUMERIC,
    3 AS race_number
FROM Preliminary p
WHERE NOT p.co_applicant_race_3 = '';

INSERT INTO CoApplicant_race(loan_id, race_id, race_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.co_applicant_race_4, '')::NUMERIC,
    4 AS race_number
FROM Preliminary p
WHERE NOT p.co_applicant_race_4 = '';

INSERT INTO CoApplicant_race(loan_id, race_id, race_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.co_applicant_race_5, '')::NUMERIC,
    5 AS race_number
FROM Preliminary p
WHERE NOT p.co_applicant_race_5 = '';
-- CoApplicant_race ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

-- Denial Tables
INSERT INTO Denial(denial_id, denial_name)
SELECT DISTINCT
    NULLIF (p.denial_reason_1, '')::NUMERIC,
    p.denial_reason_name_1
FROM Preliminary p
WHERE NOT p.denial_reason_1 = '';

INSERT INTO Loan_denial(loan_id, denial_id, denial_reason_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.denial_reason_1, '')::NUMERIC,
    1
FROM Preliminary p
WHERE NOT p.denial_reason_1 = '';

INSERT INTO Loan_denial(loan_id, denial_id, denial_reason_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.denial_reason_2, '')::NUMERIC,
    2
FROM Preliminary p
WHERE NOT p.denial_reason_2 = '';

INSERT INTO Loan_denial(loan_id, denial_id, denial_reason_number)
SELECT DISTINCT
    p.loan_id,
    NULLIF (p.denial_reason_3, '')::NUMERIC,
    3
FROM Preliminary p
WHERE NOT p.denial_reason_3 = '';


-- Location

INSERT INTO Location (
    state_code,
    census_tract_number,
    msamd,
    population,
    minority_population,
    hud_median_family_income,
    number_of_owner_occupied_units,
    number_of_1_to_4_family_units,
    county_code,
    Tract_to_msamd_income
)
SELECT DISTINCT
    NULLIF (state_code, '')::NUMERIC,
    census_tract_number,
    NULLIF (msamd, '')::NUMERIC,
    NULLIF (population, '')::NUMERIC,
    NULLIF (minority_population, '')::NUMERIC,
    NULLIF (hud_median_family_income, '')::NUMERIC,
    NULLIF (number_of_owner_occupied_units, '')::NUMERIC,
    NULLIF (number_of_1_to_4_family_units, '')::NUMERIC,
    NULLIF (county_code, '')::NUMERIC,
    NULLIF (Tract_to_msamd_income, '')::NUMERIC
FROM Preliminary;

ALTER TABLE LOCATION ADD location_id Serial PRIMARY KEY;



-- Insert loan data from Preliminary table to Loans table
INSERT INTO Loan (
    loan_id,
    respondent_id, -- foreign key
    as_of_year,
    agency_code, 
    loan_type, 
    property_type, 
    loan_purpose, 
    owner_occupancy,
    loan_amount_000s, 
    preapproval, 
    action_taken, 
    co_applicant_ethnicity, 
    co_applicant_sex, 
    purchaser_type, -- may go into respondent
    Rate_spread, 
    hoepa_status, -- what
    lien_status, 
    edit_status,
    sequence_number, 
    application_date_indicator,
    Applicant_income_000s, 
    applicant_ethnicity, 
    applicant_sex,
    location_id
)
SELECT 
    p.loan_id,
    p.respondent_id,
    NULLIF (p.as_of_year, '')::NUMERIC,
    NULLIF (p.agency_code, '')::NUMERIC,
    NULLIF (p.loan_type, '')::NUMERIC, 
    NULLIF (p.property_type, '')::NUMERIC, 
    NULLIF (p.loan_purpose, '')::NUMERIC, 
    NULLIF (p.owner_occupancy, '')::NUMERIC,
    NULLIF (p.loan_amount_000s, '')::NUMERIC, 
    NULLIF (p.preapproval, '')::NUMERIC, 
    NULLIF (p.action_taken, '')::NUMERIC, 
    NULLIF (p.co_applicant_ethnicity, '')::NUMERIC, 
    NULLIF (p.co_applicant_sex, '')::NUMERIC, 
    NULLIF (p.purchaser_type, '')::NUMERIC, -- may go into respondent
    p.Rate_spread, 
    NULLIF (p.hoepa_status, '')::NUMERIC, 
    NULLIF (p.lien_status, '')::NUMERIC, 
    NULLIF (p.edit_status, '')::NUMERIC,
    NULLIF (p.sequence_number, '')::NUMERIC, 
    NULLIF (p.application_date_indicator, '')::NUMERIC,
    NULLIF (p.Applicant_income_000s, '')::NUMERIC, 
    NULLIF (p.applicant_ethnicity, '')::NUMERIC, 
    NULLIF (p.applicant_sex, '')::NUMERIC,
    l.location_id
FROM Preliminary p
Join Location l
ON NULLIF(p.state_code, '')::NUMERIC IS NOT DISTINCT FROM l.state_code
AND NULLIF(p.county_code, '')::NUMERIC IS NOT DISTINCT FROM l.county_code
AND p.census_tract_number = l.census_tract_number
AND NULLIF(p.msamd, '')::NUMERIC IS NOT DISTINCT FROM l.msamd
AND NULLIF(p.population, '')::NUMERIC IS NOT DISTINCT FROM l.population
AND NULLIF(p.minority_population, '')::NUMERIC IS NOT DISTINCT FROM l.minority_population
AND NULLIF(p.hud_median_family_income, '')::NUMERIC IS NOT DISTINCT FROM l.hud_median_family_income
AND NULLIF(p.tract_to_msamd_income, '')::NUMERIC IS NOT DISTINCT FROM l.tract_to_msamd_income
AND NULLIF(p.number_of_owner_occupied_units, '')::NUMERIC IS NOT DISTINCT FROM l.number_of_owner_occupied_units
AND NULLIF(p.number_of_1_to_4_family_units, '')::NUMERIC IS NOT DISTINCT FROM l.number_of_1_to_4_family_units;

-- NOT WORKING
-- UPDATE Loan l
-- SET location_id = (
--     SELECT location_id 
--     FROM Location loc
--     WHERE 
--         COALESCE(loc.census_tract_number, '') = COALESCE((
--             SELECT census_tract_number FROM Preliminary p WHERE p.respondent_id = l.respondent_id
--         ), '') 
--         AND COALESCE(loc.county_code, '') = COALESCE((
--             SELECT county_code FROM Preliminary p WHERE p.respondent_id = l.respondent_id
--         ), '')
--         AND COALESCE(loc.state_code, '') = COALESCE((
--             SELECT state_code FROM Preliminary p WHERE p.respondent_id = l.respondent_id
--         ), '')
-- );


-- Step 3: add foreign keys

-- Loan Table
ALTER TABLE Loan
    ADD CONSTRAINT fk_agency_code FOREIGN KEY (agency_code) REFERENCES Agency_type(agency_code),
    ADD CONSTRAINT fk_loan_type FOREIGN KEY (loan_type) REFERENCES Loan_Type(loan_type),
    ADD CONSTRAINT fk_property_type FOREIGN KEY (property_type) REFERENCES Property_type(property_type),
    ADD CONSTRAINT fk_loan_purpose FOREIGN KEY (loan_purpose) REFERENCES Loan_purpose(loan_purpose),
    ADD CONSTRAINT fk_owner_occupancy FOREIGN KEY (owner_occupancy) REFERENCES Owner_occupancy(owner_occupancy),
    ADD CONSTRAINT fk_preapproval FOREIGN KEY (preapproval) REFERENCES Preapproval(preapproval),
    ADD CONSTRAINT fk_action_taken FOREIGN KEY (action_taken) REFERENCES Action_taken(action_taken),
    ADD CONSTRAINT fk_applicant_ethnicity FOREIGN KEY (applicant_ethnicity) REFERENCES Applicant_ethnicity(applicant_ethnicity),
    ADD CONSTRAINT fk_co_applicant_ethnicity FOREIGN KEY (co_applicant_ethnicity) REFERENCES Co_applicant_ethnicity(co_applicant_ethnicity),
    ADD CONSTRAINT fk_applicant_sex FOREIGN KEY (applicant_sex) REFERENCES Applicant_sex(applicant_sex),
    ADD CONSTRAINT fk_co_applicant_sex FOREIGN KEY (co_applicant_sex) REFERENCES Co_applicant_sex(co_applicant_sex),
    ADD CONSTRAINT fk_purchaser_type FOREIGN KEY (purchaser_type) REFERENCES Purchaser_type(purchaser_type),
    ADD CONSTRAINT fk_hoepa_status FOREIGN KEY (hoepa_status) REFERENCES Hoepa_status(hoepa_status),
    ADD CONSTRAINT fk_lien_status FOREIGN KEY (lien_status) REFERENCES Lien_status(lien_status),
    ADD CONSTRAINT fk_Location FOREIGN KEY (location_id) REFERENCES LOCATION(location_id);

ALTER TABLE Applicant_race
ADD CONSTRAINT fk_Applicant_to_race
Foreign Key (race_id) REFERENCES Race(race_id);

ALTER TABLE CoApplicant_race
ADD CONSTRAINT fk_CoApplicant_to_race
Foreign Key (race_id) REFERENCES Race(race_id);

ALTER TABLE Loan_denial
ADD CONSTRAINT fk_Loan_denial
FOREIGN KEY (denial_id) REFERENCES Denial(denial_id);

Alter Table LOCATION
    ADD CONSTRAINT fk_state_code FOREIGN KEY (state_code) REFERENCES State(state_code),
    ADD CONSTRAINT fk_msamd FOREIGN KEY (msamd) REFERENCES Msamd(msamd),
    ADD CONSTRAINT fk_county_code FOREIGN KEY (county_code) REFERENCES County(county_code);

-- ALTER TABLE Loan 
-- ADD CONSTRAINT Loan_to_Location
-- FOREIGN KEY (census_tract_number) REFERENCES Location(census_tract_number);



-- Check if the functional dependency holds
-- This query should return 0 rows if the functional dependency is valid
-- (i.e., each agency_type maps to exactly one agency_name)
-- SELECT agency_code, COUNT(DISTINCT agency_name) as name_count
-- FROM Preliminary
-- GROUP BY agency_code
-- HAVING COUNT(DISTINCT agency_name) > 1;

-- SELECT COUNT(*) FROM Applicant_race;
-- SELECT * FROM Applicant_race;

-- SELECT * FROM Applicant_race;
-- SELECT respondent_id, applicant_race_1, Applicant_income_000s, applicant_ethnicity FROM Preliminary WHERE respondent_id = '22-1487101';