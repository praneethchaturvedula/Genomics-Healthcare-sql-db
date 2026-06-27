#File 1_Schema.sql
######################################################################
                   #"GENOMICS HEALTHCARE"
######################################################################
Create database Genomics_Healthcare;

use Genomics_Healthcare;

Create table patients (
patient_id int,
patient_name varchar(200),
age int,
gender varchar(100),
disease varchar(150),
city varchar(150)
);

create table gene_mutations (
mutation_id int,
patient_id int,
gene_name varchar(100),
mutation_type varchar(150),
expression_level decimal (3,1)
);

create table treatments (
treatment_id int,
patient_id int,
drug_name varchar(200),
treatment_cost int,
treatment_year year
);

create table patients_1 (
patient_id int,
patient_name varchar(200),
disease varchar(200),
city varchar(200)
);

create table lab_reports (
report_id int,
patient_id int,
test_name varchar(100),
test_result varchar(100)
);

Create table medications (
med_id int,
patient_id int,
medicine_name varchar(200),
dosage varchar(150)
);

create table doctors (
doctor_id int,
doctor_name varchar(150),
specialization varchar(100)
);

create table appointments (
appointment_id int,
patient_id int,
doctor_id int,
appointment_date date
);
