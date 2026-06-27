 #File 3_Questions and Queries.sql
######################################################################
                       #"GENOMICS HEALTHCARE"
######################################################################
 
#Q1: Find all patients diagnosed with Cancer.
Select *
from patients
where disease = 'Cancer';

#Q2: Find all patients older than 40.
Select *
from patients
where age >40;

#Q3: List all patients from Hyderabad or Mumbai.
Select *
from patients
where city in ('Hyderabad', 'Mumbai');

#Q4: Find the number of patients in each city.
Select city,count(*) as total_patients
from patients
group by city;

#Q5: Find diseases diagnosed in more than 1 patient.
select disease,count(*) as total_patients
from patients
group by disease
having total_patients > 1;

#Q6: Find diseases where the average patient age is above 40.
Select disease,avg(age) as avg_age
from patients
group by disease
having avg_age > 40;

#Q7: Find cities with more than 1 patient.
Select city,count(*) as total_patient
from patients
group by city
having total_patient >1;

#Q8: Find the top 2 oldest patients.
Select patient_name,age
from patients
order by age desc
limit 2;

#Q9: Find all gene mutations with an expression level greater than 7.
Select *
from gene_mutations
where expression_level > 7;

#Q10: Find the highest expression level recorded for each mutation type.
Select mutation_type,max(expression_level) as max_expression
from gene_mutations
group by mutation_type;

#Q11: Find genes with an average expression level greater than 6.
Select gene_name,avg(expression_level) as avg_expression
from gene_mutations
group by gene_name
having avg_expression > 6;

#Q12: Find the gene mutation with the second-highest expression level.
Select gene_name,expression_level
from gene_mutations
order by expression_level desc
limit 1 offset 1;

#Q13: Find all treatments costing more than 20000.
Select *
from treatments
where treatment_cost > 20000;

#Q14: Find the average treatment cost across all patients.
Select avg(treatment_cost) as avg_treatment_cost
from treatments;

#Q15: Find the top 3 most expensive treatments.
Select drug_name,treatment_cost
from treatments
order by treatment_cost desc
limit 3;

#Q16: List each patient along with the gene mutation they have.
select patients.patient_name,gene_mutations.gene_name
from patients
inner join gene_mutations
on patients.patient_id = gene_mutations.patient_id;

#Q17: List each patient along with their disease and the drug used for treatment.
Select patients.patient_name,patients.disease,treatments.drug_name
from patients
inner join treatments
on patients.patient_id = treatments.patient_id;

#Q18: Find patients who have a Missense type gene mutation.
Select patients.patient_name, gene_mutations.gene_name, gene_mutations.mutation_type
from patients
inner join gene_mutations
on patients.patient_id = gene_mutations.patient_id
where gene_mutations.mutation_type = 'Missense';

#Q19: Find the total treatment cost incurred by each patient.
Select patients.patient_name,sum(treatments.treatment_cost) as total_cost
from patients
inner join treatments
on patients.patient_id = treatments.patient_id
group by patients.patient_name;

#Q20: List each patient along with their lab test name.
Select patients_1.patient_name,lab_reports.test_name
from patients_1
inner join lab_reports
on patients_1.patient_id = lab_reports.patient_id;

#Q21: List each patient along with the medicine prescribed to them.
Select patients_1.patient_name,medications.medicine_name
from patients_1
inner join medications
on patients_1.patient_id = medications.patient_id;

#Q22: List each patient along with the doctor they had an appointment with.
Select patients_1.patient_name,doctors.doctor_name
from patients_1
inner join appointments
on patients_1.patient_id = appointments.patient_id
inner join doctors
on appointments.doctor_id = doctors.doctor_id;

#Q23: List each patient's disease along with the medicine prescribed.
Select patients_1.patient_name,patients_1.disease,medications.medicine_name
from patients_1
inner join medications
on patients_1.patient_id = medications.patient_id;

#Q24: List each patient along with their lab test result.
Select patients_1.patient_name,lab_reports.test_result
from patients_1
inner join lab_reports
on patients_1.patient_id = lab_reports.patient_id;

#Q25: List each doctor along with their specialization and the patients they treated.
Select doctors.doctor_name, doctors.specialization,patients_1.patient_name
from doctors
inner join appointments
on doctors.doctor_id = appointments.doctor_id
inner join patients_1
on appointments.patient_id = patients_1.patient_id;

#Q26: (Repeat) List each doctor along with their specialization and the patients they treated.
Select doctors.doctor_name,doctors.specialization,patients_1.patient_name
from doctors
inner join appointments
on doctors.doctor_id = appointments.doctor_id 
inner join patients_1
on appointments.patient_id = patients_1.patient_id;

#Q27: Find the doctor assigned to each Cancer patient.
Select patients_1.patient_name,patients_1.disease,doctors.doctor_name
from patients_1
inner join appointments
on patients_1.patient_id = appointments.patient_id
inner join doctors
on appointments.doctor_id = doctors.doctor_id
where disease = 'Cancer';

#Q28: List each patient along with their appointment date.
Select patients_1.patient_name,appointments.appointment_date
from patients_1
inner join appointments
on patients_1.patient_id = appointments.patient_id;

#Q29: Find patients whose lab test result was High.
Select patients_1.patient_name,lab_reports.test_result
from patients_1
inner join lab_reports
on patients_1.patient_id= lab_reports.patient_id
where test_result = 'High';

#Q30: List each patient's name along with the medicine and dosage prescribed.
Select patients_1.patient_name, medications.medicine_name, medications.dosage
from medications
inner join patients_1
on medications.patient_id = patients_1.patient_id;

#Q31: List each patient along with the specialization of the doctor they visited.
Select patients_1.patient_name,doctors.specialization
from patients_1
inner join appointments
on patients_1.patient_id = appointments.patient_id
inner join doctors
on appointments.doctor_id = doctors.doctor_id;

#Q32: Find the medicines prescribed to Diabetes patients.
Select patients_1.patient_name,medications.medicine_name
from patients_1
inner join medications
on patients_1.patient_id = medications.patient_id
where disease = 'Diabetes';

#Q33: List each doctor along with their appointment dates.
Select doctors.doctor_name,appointments.appointment_date
from doctors
inner join appointments
on doctors.doctor_id = appointments.doctor_id;

#Q34: Find patients whose lab test result was Abnormal.
select patients_1.patient_name,lab_reports.test_result
from patients_1
inner join lab_reports
on patients_1.patient_id = lab_reports.patient_id
where test_result = 'Abnormal';

#Q35: List each patient's disease along with the lab test conducted.
Select patients_1.patient_name, patients_1.disease, lab_reports.test_name
from patients_1
inner join lab_reports
on patients_1.patient_id = lab_reports.patient_id;

#Q36: Find the doctor who treated each Cancer patient.
Select doctors.doctor_name,patients_1.patient_name
from doctors
inner join appointments
on doctors.doctor_id = appointments.doctor_id
inner join patients_1
on appointments.patient_id = patients_1.patient_id
where disease = 'Cancer';

#Q37: List each patient along with their doctor, the doctor's specialization, and the appointment date.
Select patients_1.patient_name, 
doctors.doctor_name, 
doctors.specialization,
appointments.appointment_date
from appointments
inner join patients_1
on appointments.patient_id = patients_1.patient_id
inner join doctors
on appointments.doctor_id = doctors.doctor_id;

#Q38: (Repeat) List each patient along with their doctor, the doctor's specialization, and the appointment date.
Select patients_1.patient_name, 
doctors.doctor_name, 
doctors.specialization, 
appointments.appointment_date
from appointments
inner join patients_1
on appointments.patient_id = patients_1.patient_id
inner join doctors
on appointments.doctor_id = doctors.doctor_id;

#Q39: (Repeat) List each patient along with their doctor, the doctor's specialization, and the appointment date.
Select patients_1.patient_name,doctors.doctor_name,
doctors.specialization,appointments.appointment_date
from appointments
inner join patients_1
on appointments.patient_id = patients_1.patient_id
inner join doctors
on appointments.doctor_id = doctors.doctor_id;

#Q40: List each patient along with their lab test name and prescribed medicine.
Select patients_1.patient_name, lab_reports.test_name, medications.medicine_name
from patients_1
inner join lab_reports
on patients_1.patient_id = lab_reports.patient_id
inner join medications
on patients_1.patient_id = medications.patient_id;

#Q41: Find the doctor assigned to each Diabetes patient.
Select doctors.doctor_name,patients_1.disease,patients_1.patient_name
from patients_1
inner join appointments
on patients_1.patient_id = appointments.patient_id
inner join doctors
on appointments.doctor_id = doctors.doctor_id
where disease = 'Diabetes';

#Q42: Generate a complete patient profile including disease, lab test, medicine, doctor and specialization.
Select patients_1.patient_name,patients_1.disease, lab_reports.test_name, lab_reports.test_result,
medications.medicine_name, medications.dosage, doctors.doctor_name, doctors.specialization
from patients_1
join lab_reports
on patients_1.patient_id = lab_reports.patient_id
join medications
on patients_1.patient_id = medications.patient_id
join appointments
on patients_1.patient_id = appointments.patient_id
join doctors
on appointments.doctor_id = doctors.doctor_id;

#Q43: (Repeat, using table aliases) Generate a complete patient profile including disease, lab test, medicine, doctor and specialization.
select p1.patient_name, lr.test_name, lr.test_result, m.medicine_name, 
m.dosage, d.doctor_name, d.specialization
from patients_1 as p1
join lab_reports as lr
on p1.patient_id = lr.patient_id
join medications as m
on p1.patient_id = m.patient_id
join appointments as a
on p1.patient_id = a.patient_id
join doctors as d
on a.doctor_id = d.doctor_id;

#Q44: List each patient along with their appointment date (using table aliases).
Select p1.patient_name, a.appointment_date
from patients_1 as p1 join appointments as a
on p1.patient_id = a.patient_id;

#Q45: List each appointment along with the patient name and doctor name.
Select a.appointment_date, p1.patient_name, d.doctor_name
from patients_1 as p1
join appointments as a
on p1.patient_id = a.patient_id
join doctors as d
on a.doctor_id = d.doctor_id;

#Q46: List each patient's disease along with the medicine prescribed (using table aliases).
Select p1.patient_name, p1.disease, m.medicine_name
from patients_1 as p1
join medications as m
on p1.patient_id = m.patient_id;

#Q47: List each patient along with their lab test name and result (using table aliases).
Select p1.patient_name, lr.test_name, lr.test_result
from patients_1 as p1
join lab_reports as lr
on p1.patient_id = lr.patient_id;

#Q48: List each patient along with their medication ID, medicine name, and dosage.
Select m.patient_id, p1.patient_name, m.med_id, m.medicine_name, m.dosage
from patients_1 as p1
join medications as m
on p1.patient_id = m.patient_id;

#Q49: List each doctor along with their appointment ID and date.
Select a.doctor_id, d.doctor_name, a.appointment_id, a.appointment_date
from doctors as d
join appointments as a
on d.doctor_id = a.doctor_id;

#Q50: List each patient along with their lab report ID, test name, and result.
Select p1.patient_name, lr.report_id, lr.test_name, lr.test_result
from patients_1 as p1
join lab_reports as lr
on p1.patient_id = lr.patient_id;

#Q51: List each medication along with the patient's name, ID, disease, and city.
Select m.med_id, m.medicine_name, m.dosage, p1.patient_name, p1.patient_id,
p1.disease,p1.city
from medications as m
join patients_1 as p1
on m.patient_id = p1.patient_id;

#Q52: List each appointment along with the doctor's ID, name, and specialization.
Select a.appointment_id, a.appointment_date, d.doctor_id,
d.doctor_name, d.specialization
from appointments as a
join doctors as d
on a.doctor_id = d.doctor_id;

#Q53: List each patient's full profile along with their lab report details.
Select p1.patient_name, p1.patient_id, p1.disease, p1.city, lr.report_id,
lr.test_name, lr.test_result
from patients_1 as p1
join lab_reports as lr
on p1.patient_id = lr.patient_id;

#Q54: List each patient along with their doctor's name, specialization, and appointment date (using aliases).
Select p1.patient_name, d.doctor_name, a.appointment_date, d.specialization
from patients_1 as p1
join appointments as a
on p1.patient_id = a.patient_id
join doctors as d
on a.doctor_id = d.doctor_id;

#Q55: List each patient's disease along with the medicine and dosage prescribed.
Select p1.patient_name, p1.disease, m.medicine_name, m.dosage
from patients_1 as p1
join medications as m
on p1.patient_id = m.patient_id;

#Q56: List each patient along with their lab test, medicine, and appointment date.
select p1.patient_name, lr.test_name, m.medicine_name, a.appointment_date
from patients_1 as p1
join lab_reports as lr
on p1.patient_id = lr.patient_id
join medications as m
on p1.patient_id = m.patient_id
join appointments as a
on p1.patient_id = a.patient_id;

#Q57: List each patient along with their doctor, medicine, and lab test result.
select p1.patient_name, d.doctor_name, m.medicine_name, lr.test_result
from patients_1 as p1
join medications as m
on p1.patient_id = m.patient_id
join lab_reports as lr
on p1.patient_id = lr.patient_id
join appointments as a
on p1.patient_id = a.patient_id
join doctors as d
on a.doctor_id = d.doctor_id;

#Q58: Generate a complete patient record combining disease, lab test, medicine, doctor specialization, and appointment date.
Select p1.patient_name, p1.disease, lr.test_name, lr.test_result,
m.medicine_name, m.dosage, d.doctor_name,
d.specialization, a.appointment_date
from patients_1 as p1
join lab_reports as lr
on p1.patient_id = lr.patient_id
join medications as m
on p1.patient_id = m.patient_id
join appointments as a
on p1.patient_id = a.patient_id
join doctors as d
on a.doctor_id = d.doctor_id;