
CREATE TABLE Loan (
    loan_id PRIMARY KEY NOT NULL,
    respondent_id NOT NULL, 
    as_of_year NUMERIC,
    agency_code NUMERIC, 
    loan_type NUMERIC, 
    property_type  , 
    loan_purpose NUMERIC, 
    owner_occupancy NUMERIC,
    loan_amount_000s NUMERIC, 
    preapproval NUMERIC, 
    action_taken NUMERIC, 
    co_applicant_ethnicity NUMERIC, 
    co_applicant_sex NUMERIC, 
    purchaser_type NUMERIC, 
    Rate_spread, 
    hoepa_status NUMERIC, 
    lien_status NUMERIC, 
    edit_status NUMERIC,
    sequence_number NUMERIC, 
    application_date_indicator NUMERIC,
    Applicant_income_000s NUMERIC, 
    applicant_ethnicity NUMERIC, 
    applicant_sex NUMERIC,
    location_id
);


CREATE TABLE Location (
    state_code NUMERIC,
    census_tract_number NOT NULL,
    msamd NUMERIC,
    population NUMERIC,
    minority_population NUMERIC,
    hud_median_family_income NUMERIC,
    number_of_owner_occupied_units NUMERIC,
    number_of_1_to_4_family_units NUMERIC,
    county_code NUMERIC,
    Tract_to_msamd_income NUMERIC
);

CREATE TABLE Agency_type(agency_code NUMERIC PRIMARY KEY, agency_abbr,  agency_name);
CREATE TABLE Loan_Type(loan_type NUMERIC PRIMARY KEY, loan_type_name);
CREATE TABLE Property_type(property_type NUMERIC PRIMARY KEY,property_type_name);
CREATE TABLE Loan_purpose(loan_purpose NUMERIC PRIMARY KEY, loan_purpose_name);
CREATE TABLE Owner_occupancy(owner_occupancy NUMERIC PRIMARY KEY, owner_occupancy_name);
CREATE TABLE Preapproval(preapproval NUMERIC PRIMARY KEY, preapproval_name);
CREATE TABLE Action_taken(action_taken NUMERIC PRIMARY KEY, action_taken_name);
CREATE TABLE Msamd(msamd NUMERIC PRIMARY KEY, msamd_name);
CREATE TABLE State(state_code NUMERIC PRIMARY KEY, state_abbr, state_name);
CREATE TABLE County(county_code NUMERIC PRIMARY KEY, county_name);
CREATE TABLE Applicant_ethnicity(applicant_ethnicity NUMERIC PRIMARY KEY, applicant_ethnicity_name);
CREATE TABLE Co_applicant_ethnicity(co_applicant_ethnicity NUMERIC PRIMARY KEY, co_applicant_ethnicity_name);
CREATE TABLE Applicant_sex(applicant_sex NUMERIC PRIMARY KEY, applicant_sex_name);
CREATE TABLE Co_applicant_sex(co_applicant_sex NUMERIC PRIMARY KEY, co_applicant_sex_name);
CREATE TABLE Purchaser_type(purchaser_type NUMERIC PRIMARY KEY, purchaser_type_name);
CREATE TABLE Hoepa_status(hoepa_status NUMERIC PRIMARY KEY, hoepa_status_name);
CREATE TABLE Lien_status(lien_status NUMERIC PRIMARY KEY, lien_status_name);
CREATE TABLE Edit_status(edit_status NUMERIC PRIMARY KEY, edit_status_name);

Create Table Applicant_race(loan_id, race_id, race_number, PRIMARY KEY (loan_id, race_number)); -- race_number = 1,2,3,4,5
Create Table CoApplicant_race(loan_id, race_id, race_number, PRIMARY KEY (loan_id, race_number));
Create Table Race(race_id PRIMARY KEY, race_name);

Create Table Loan_denial(loan_id, denial_id, denial_reason_number NUMERIC, PRIMARY KEY (loan_id, denial_reason_number));
Create Table Denial(denial_id PRIMARY KEY, denial_name);

ALTER TABLE LOCATION ADD location_id Serial PRIMARY KEY;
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