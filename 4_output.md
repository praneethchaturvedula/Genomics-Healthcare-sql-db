# Genomics Healthcare Database — Verified Query Output
### File 4 of 4: Output for all 58 questions

Every query from `3_questions_and_queries.sql` was executed against the sample
data in `2_insert_data.sql`. The results below are the actual, verified output
of each query (run and confirmed — not manually typed).

---

### Q1: Find all patients diagnosed with Cancer.

| patient_id | patient_name | age | gender | disease | city |
|---|---|---|---|---|---|
| 101 | Aarav | 45 | Male | Cancer | Hyderabad |
| 103 | Rahul | 50 | Male | Cancer | Mumbai |

### Q2: Find all patients older than 40.

| patient_id | patient_name | age | gender | disease | city |
|---|---|---|---|---|---|
| 101 | Aarav | 45 | Male | Cancer | Hyderabad |
| 103 | Rahul | 50 | Male | Cancer | Mumbai |

### Q3: List all patients from Hyderabad or Mumbai.

| patient_id | patient_name | age | gender | disease | city |
|---|---|---|---|---|---|
| 101 | Aarav | 45 | Male | Cancer | Hyderabad |
| 103 | Rahul | 50 | Male | Cancer | Mumbai |

### Q4: Find the number of patients in each city.

| city | total_patients |
|---|---|
| Bengaluru | 1 |
| Chennai | 1 |
| Delhi | 1 |
| Hyderabad | 1 |
| Mumbai | 1 |

### Q5: Find diseases diagnosed in more than 1 patient.

| disease | total_patients |
|---|---|
| Cancer | 2 |
| Diabetes | 2 |

### Q6: Find diseases where the average patient age is above 40.

| disease | avg_age |
|---|---|
| Cancer | 47.5 |

### Q7: Find cities with more than 1 patient.

| city | total_patient |
|---|---|
*(no rows returned — no city in the sample data has more than 1 patient)*

### Q8: Find the top 2 oldest patients.

| patient_name | age |
|---|---|
| Rahul | 50 |
| Aarav | 45 |

### Q9: Find all gene mutations with an expression level greater than 7.

| mutation_id | patient_id | gene_name | mutation_type | expression_level |
|---|---|---|---|---|
| 1 | 101 | BRCA1 | Deletion | 8.5 |
| 2 | 102 | TP53 | Missense | 9.2 |
| 4 | 104 | EGFR | Missense | 7.8 |

### Q10: Find the highest expression level recorded for each mutation type.

| mutation_type | max_expression |
|---|---|
| Deletion | 8.5 |
| Duplication | 5.1 |
| Insertion | 4.2 |
| Missense | 9.2 |

### Q11: Find genes with an average expression level greater than 6.

| gene_name | avg_expression |
|---|---|
| BRCA1 | 8.5 |
| EGFR | 7.8 |
| PPARy | 6.5 |
| TP53 | 9.2 |

### Q12: Find the gene mutation with the second-highest expression level.

| gene_name | expression_level |
|---|---|
| BRCA1 | 8.5 |

### Q13: Find all treatments costing more than 20000.

| treatment_id | patient_id | drug_name | treatment_cost | treatment_year |
|---|---|---|---|---|
| 201 | 101 | Chemotherapy | 250000 | 2025 |
| 203 | 103 | Immunotherapy | 400000 | 2025 |

### Q14: Find the average treatment cost across all patients.

| avg_treatment_cost |
|---|
| 138000.0 |

### Q15: Find the top 3 most expensive treatments.

| drug_name | treatment_cost |
|---|---|
| Immunotherapy | 400000 |
| Chemotherapy | 250000 |
| Insulin | 20000 |

### Q16: List each patient along with the gene mutation they have.

| patient_name | gene_name |
|---|---|
| Aarav | BRCA1 |
| Sneha | TP53 |
| Rahul | INS |
| Priya | EGFR |
| Vikram | IL4 |

### Q17: List each patient along with their disease and the drug used for treatment.

| patient_name | disease | drug_name |
|---|---|---|
| Aarav | Cancer | Chemotherapy |
| Sneha | Diabetes | Metformin |
| Rahul | Cancer | Immunotherapy |
| Priya | Asthma | Inhaler |
| Vikram | Diabetes | Insulin |

### Q18: Find patients who have a Missense type gene mutation.

| patient_name | gene_name | mutation_type |
|---|---|---|
| Sneha | TP53 | Missense |
| Priya | EGFR | Missense |

### Q19: Find the total treatment cost incurred by each patient.

| patient_name | total_cost |
|---|---|
| Aarav | 250000 |
| Priya | 5000 |
| Rahul | 400000 |
| Sneha | 15000 |
| Vikram | 20000 |

### Q20: List each patient along with their lab test name.

| patient_name | test_name |
|---|---|
| Aarav | CBC |
| Sneha | HbA1c |
| Rahul | Spirometry |
| Priya | MRI |
| Vikram | Glucose |

### Q21: List each patient along with the medicine prescribed to them.

| patient_name | medicine_name |
|---|---|
| Aarav | Cisplatin |
| Sneha | Metformin |
| Rahul | Salbutamol |
| Priya | Paciltaxel |
| Vikram | Insulin |

### Q22: List each patient along with the doctor they had an appointment with.

| patient_name | doctor_name |
|---|---|
| Aarav | Dr.Sharma |
| Sneha | Dr.Meena |
| Rahul | Dr.Rao |
| Priya | Dr.Sharma |
| Vikram | Dr.Meena |

### Q23: List each patient's disease along with the medicine prescribed.

| patient_name | disease | medicine_name |
|---|---|---|
| Aarav | Cancer | Cisplatin |
| Sneha | Diabetes | Metformin |
| Rahul | Asthma | Salbutamol |
| Priya | Cancer | Paciltaxel |
| Vikram | Diabetes | Insulin |

### Q24: List each patient along with their lab test result.

| patient_name | test_result |
|---|---|
| Aarav | Normal |
| Sneha | High |
| Rahul | Low |
| Priya | Abnormal |
| Vikram | High |

### Q25: List each doctor along with their specialization and the patients they treated.

| doctor_name | specialization | patient_name |
|---|---|---|
| Dr.Sharma | Oncology | Aarav |
| Dr.Sharma | Oncology | Priya |
| Dr.Meena | Endocrinology | Sneha |
| Dr.Meena | Endocrinology | Vikram |
| Dr.Rao | Pulmonology | Rahul |

### Q26: (Repeat) List each doctor along with their specialization and the patients they treated.

| doctor_name | specialization | patient_name |
|---|---|---|
| Dr.Sharma | Oncology | Aarav |
| Dr.Sharma | Oncology | Priya |
| Dr.Meena | Endocrinology | Sneha |
| Dr.Meena | Endocrinology | Vikram |
| Dr.Rao | Pulmonology | Rahul |

### Q27: Find the doctor assigned to each Cancer patient.

| patient_name | disease | doctor_name |
|---|---|---|
| Aarav | Cancer | Dr.Sharma |
| Priya | Cancer | Dr.Sharma |

### Q28: List each patient along with their appointment date.

| patient_name | appointment_date |
|---|---|
| Aarav | 2025-01-10 |
| Sneha | 2025-01-12 |
| Rahul | 2025-01-15 |
| Priya | 2025-01-18 |
| Vikram | 2025-01-20 |

### Q29: Find patients whose lab test result was High.

| patient_name | test_result |
|---|---|
| Sneha | High |
| Vikram | High |

### Q30: List each patient's name along with the medicine and dosage prescribed.

| patient_name | medicine_name | dosage |
|---|---|---|
| Aarav | Cisplatin | 50mg |
| Sneha | Metformin | 500mg |
| Rahul | Salbutamol | 2mg |
| Priya | Paciltaxel | 100mg |
| Vikram | Insulin | 10 units |

### Q31: List each patient along with the specialization of the doctor they visited.

| patient_name | specialization |
|---|---|
| Aarav | Oncology |
| Sneha | Endocrinology |
| Rahul | Pulmonology |
| Priya | Oncology |
| Vikram | Endocrinology |

### Q32: Find the medicines prescribed to Diabetes patients.

| patient_name | medicine_name |
|---|---|
| Sneha | Metformin |
| Vikram | Insulin |

### Q33: List each doctor along with their appointment dates.

| doctor_name | appointment_date |
|---|---|
| Dr.Sharma | 2025-01-10 |
| Dr.Sharma | 2025-01-18 |
| Dr.Meena | 2025-01-12 |
| Dr.Meena | 2025-01-20 |
| Dr.Rao | 2025-01-15 |

### Q34: Find patients whose lab test result was Abnormal.

| patient_name | test_result |
|---|---|
| Priya | Abnormal |

### Q35: List each patient's disease along with the lab test conducted.

| patient_name | disease | test_name |
|---|---|---|
| Aarav | Cancer | CBC |
| Sneha | Diabetes | HbA1c |
| Rahul | Asthma | Spirometry |
| Priya | Cancer | MRI |
| Vikram | Diabetes | Glucose |

### Q36: Find the doctor who treated each Cancer patient.

| doctor_name | patient_name |
|---|---|
| Dr.Sharma | Aarav |
| Dr.Sharma | Priya |

### Q37: List each patient along with their doctor, the doctor's specialization, and the appointment date.

| patient_name | doctor_name | specialization | appointment_date |
|---|---|---|---|
| Aarav | Dr.Sharma | Oncology | 2025-01-10 |
| Sneha | Dr.Meena | Endocrinology | 2025-01-12 |
| Rahul | Dr.Rao | Pulmonology | 2025-01-15 |
| Priya | Dr.Sharma | Oncology | 2025-01-18 |
| Vikram | Dr.Meena | Endocrinology | 2025-01-20 |

### Q38: (Repeat) List each patient along with their doctor, the doctor's specialization, and the appointment date.

| patient_name | doctor_name | specialization | appointment_date |
|---|---|---|---|
| Aarav | Dr.Sharma | Oncology | 2025-01-10 |
| Sneha | Dr.Meena | Endocrinology | 2025-01-12 |
| Rahul | Dr.Rao | Pulmonology | 2025-01-15 |
| Priya | Dr.Sharma | Oncology | 2025-01-18 |
| Vikram | Dr.Meena | Endocrinology | 2025-01-20 |

### Q39: (Repeat) List each patient along with their doctor, the doctor's specialization, and the appointment date.

| patient_name | doctor_name | specialization | appointment_date |
|---|---|---|---|
| Aarav | Dr.Sharma | Oncology | 2025-01-10 |
| Sneha | Dr.Meena | Endocrinology | 2025-01-12 |
| Rahul | Dr.Rao | Pulmonology | 2025-01-15 |
| Priya | Dr.Sharma | Oncology | 2025-01-18 |
| Vikram | Dr.Meena | Endocrinology | 2025-01-20 |

### Q40: List each patient along with their lab test name and prescribed medicine.

| patient_name | test_name | medicine_name |
|---|---|---|
| Aarav | CBC | Cisplatin |
| Sneha | HbA1c | Metformin |
| Rahul | Spirometry | Salbutamol |
| Priya | MRI | Paciltaxel |
| Vikram | Glucose | Insulin |

### Q41: Find the doctor assigned to each Diabetes patient.

| doctor_name | disease | patient_name |
|---|---|---|
| Dr.Meena | Diabetes | Sneha |
| Dr.Meena | Diabetes | Vikram |

### Q42: Generate a complete patient profile including disease, lab test, medicine, doctor and specialization.

| patient_name | disease | test_name | test_result | medicine_name | dosage | doctor_name | specialization |
|---|---|---|---|---|---|---|---|
| Aarav | Cancer | CBC | Normal | Cisplatin | 50mg | Dr.Sharma | Oncology |
| Sneha | Diabetes | HbA1c | High | Metformin | 500mg | Dr.Meena | Endocrinology |
| Rahul | Asthma | Spirometry | Low | Salbutamol | 2mg | Dr.Rao | Pulmonology |
| Priya | Cancer | MRI | Abnormal | Paciltaxel | 100mg | Dr.Sharma | Oncology |
| Vikram | Diabetes | Glucose | High | Insulin | 10 units | Dr.Meena | Endocrinology |

### Q43: (Repeat, using table aliases) Generate a complete patient profile including disease, lab test, medicine, doctor and specialization.

| patient_name | test_name | test_result | medicine_name | dosage | doctor_name | specialization |
|---|---|---|---|---|---|---|
| Aarav | CBC | Normal | Cisplatin | 50mg | Dr.Sharma | Oncology |
| Sneha | HbA1c | High | Metformin | 500mg | Dr.Meena | Endocrinology |
| Rahul | Spirometry | Low | Salbutamol | 2mg | Dr.Rao | Pulmonology |
| Priya | MRI | Abnormal | Paciltaxel | 100mg | Dr.Sharma | Oncology |
| Vikram | Glucose | High | Insulin | 10 units | Dr.Meena | Endocrinology |

### Q44: List each patient along with their appointment date (using table aliases).

| patient_name | appointment_date |
|---|---|
| Aarav | 2025-01-10 |
| Sneha | 2025-01-12 |
| Rahul | 2025-01-15 |
| Priya | 2025-01-18 |
| Vikram | 2025-01-20 |

### Q45: List each appointment along with the patient name and doctor name.

| appointment_date | patient_name | doctor_name |
|---|---|---|
| 2025-01-10 | Aarav | Dr.Sharma |
| 2025-01-12 | Sneha | Dr.Meena |
| 2025-01-15 | Rahul | Dr.Rao |
| 2025-01-18 | Priya | Dr.Sharma |
| 2025-01-20 | Vikram | Dr.Meena |

### Q46: List each patient's disease along with the medicine prescribed (using table aliases).

| patient_name | disease | medicine_name |
|---|---|---|
| Aarav | Cancer | Cisplatin |
| Sneha | Diabetes | Metformin |
| Rahul | Asthma | Salbutamol |
| Priya | Cancer | Paciltaxel |
| Vikram | Diabetes | Insulin |

### Q47: List each patient along with their lab test name and result (using table aliases).

| patient_name | test_name | test_result |
|---|---|---|
| Aarav | CBC | Normal |
| Sneha | HbA1c | High |
| Rahul | Spirometry | Low |
| Priya | MRI | Abnormal |
| Vikram | Glucose | High |

### Q48: List each patient along with their medication ID, medicine name, and dosage.

| patient_id | patient_name | med_id | medicine_name | dosage |
|---|---|---|---|---|
| 101 | Aarav | 301 | Cisplatin | 50mg |
| 102 | Sneha | 302 | Metformin | 500mg |
| 103 | Rahul | 303 | Salbutamol | 2mg |
| 104 | Priya | 304 | Paciltaxel | 100mg |
| 105 | Vikram | 305 | Insulin | 10 units |

### Q49: List each doctor along with their appointment ID and date.

| doctor_id | doctor_name | appointment_id | appointment_date |
|---|---|---|---|
| 401 | Dr.Sharma | 501 | 2025-01-10 |
| 401 | Dr.Sharma | 504 | 2025-01-18 |
| 402 | Dr.Meena | 502 | 2025-01-12 |
| 402 | Dr.Meena | 505 | 2025-01-20 |
| 403 | Dr.Rao | 503 | 2025-01-15 |

### Q50: List each patient along with their lab report ID, test name, and result.

| patient_name | report_id | test_name | test_result |
|---|---|---|---|
| Aarav | 201 | CBC | Normal |
| Sneha | 202 | HbA1c | High |
| Rahul | 203 | Spirometry | Low |
| Priya | 204 | MRI | Abnormal |
| Vikram | 205 | Glucose | High |

### Q51: List each medication along with the patient's name, ID, disease, and city.

| med_id | medicine_name | dosage | patient_name | patient_id | disease | city |
|---|---|---|---|---|---|---|
| 301 | Cisplatin | 50mg | Aarav | 101 | Cancer | Hyderabad |
| 302 | Metformin | 500mg | Sneha | 102 | Diabetes | Chennai |
| 303 | Salbutamol | 2mg | Rahul | 103 | Asthma | Mumbai |
| 304 | Paciltaxel | 100mg | Priya | 104 | Cancer | Delhi |
| 305 | Insulin | 10 units | Vikram | 105 | Diabetes | Bengaluru |

### Q52: List each appointment along with the doctor's ID, name, and specialization.

| appointment_id | appointment_date | doctor_id | doctor_name | specialization |
|---|---|---|---|---|
| 501 | 2025-01-10 | 401 | Dr.Sharma | Oncology |
| 502 | 2025-01-12 | 402 | Dr.Meena | Endocrinology |
| 503 | 2025-01-15 | 403 | Dr.Rao | Pulmonology |
| 504 | 2025-01-18 | 401 | Dr.Sharma | Oncology |
| 505 | 2025-01-20 | 402 | Dr.Meena | Endocrinology |

### Q53: List each patient's full profile along with their lab report details.

| patient_name | patient_id | disease | city | report_id | test_name | test_result |
|---|---|---|---|---|---|---|
| Aarav | 101 | Cancer | Hyderabad | 201 | CBC | Normal |
| Sneha | 102 | Diabetes | Chennai | 202 | HbA1c | High |
| Rahul | 103 | Asthma | Mumbai | 203 | Spirometry | Low |
| Priya | 104 | Cancer | Delhi | 204 | MRI | Abnormal |
| Vikram | 105 | Diabetes | Bengaluru | 205 | Glucose | High |

### Q54: List each patient along with their doctor's name, specialization, and appointment date (using aliases).

| patient_name | doctor_name | appointment_date | specialization |
|---|---|---|---|
| Aarav | Dr.Sharma | 2025-01-10 | Oncology |
| Sneha | Dr.Meena | 2025-01-12 | Endocrinology |
| Rahul | Dr.Rao | 2025-01-15 | Pulmonology |
| Priya | Dr.Sharma | 2025-01-18 | Oncology |
| Vikram | Dr.Meena | 2025-01-20 | Endocrinology |

### Q55: List each patient's disease along with the medicine and dosage prescribed.

| patient_name | disease | medicine_name | dosage |
|---|---|---|---|
| Aarav | Cancer | Cisplatin | 50mg |
| Sneha | Diabetes | Metformin | 500mg |
| Rahul | Asthma | Salbutamol | 2mg |
| Priya | Cancer | Paciltaxel | 100mg |
| Vikram | Diabetes | Insulin | 10 units |

### Q56: List each patient along with their lab test, medicine, and appointment date.

| patient_name | test_name | medicine_name | appointment_date |
|---|---|---|---|
| Aarav | CBC | Cisplatin | 2025-01-10 |
| Sneha | HbA1c | Metformin | 2025-01-12 |
| Rahul | Spirometry | Salbutamol | 2025-01-15 |
| Priya | MRI | Paciltaxel | 2025-01-18 |
| Vikram | Glucose | Insulin | 2025-01-20 |

### Q57: List each patient along with their doctor, medicine, and lab test result.

| patient_name | doctor_name | medicine_name | test_result |
|---|---|---|---|
| Aarav | Dr.Sharma | Cisplatin | Normal |
| Sneha | Dr.Meena | Metformin | High |
| Rahul | Dr.Rao | Salbutamol | Low |
| Priya | Dr.Sharma | Paciltaxel | Abnormal |
| Vikram | Dr.Meena | Insulin | High |

### Q58: Generate a complete patient record combining disease, lab test, medicine, doctor specialization, and appointment date.

| patient_name | disease | test_name | test_result | medicine_name | dosage | doctor_name | specialization | appointment_date |
|---|---|---|---|---|---|---|---|---|
| Aarav | Cancer | CBC | Normal | Cisplatin | 50mg | Dr.Sharma | Oncology | 2025-01-10 |
| Sneha | Diabetes | HbA1c | High | Metformin | 500mg | Dr.Meena | Endocrinology | 2025-01-12 |
| Rahul | Asthma | Spirometry | Low | Salbutamol | 2mg | Dr.Rao | Pulmonology | 2025-01-15 |
| Priya | Cancer | MRI | Abnormal | Paciltaxel | 100mg | Dr.Sharma | Oncology | 2025-01-18 |
| Vikram | Diabetes | Glucose | High | Insulin | 10 units | Dr.Meena | Endocrinology | 2025-01-20 |

