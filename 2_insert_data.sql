#File 2_Insert_Data.sql
######################################################################
                       #"GENOMICS HEALTHCARE"
######################################################################

Insert into patients values
(101,'Aarav','45','Male','Cancer','Hyderabad'),
(102,'Sneha','32','Female','Diabetes','Chennai'),
(103,'Rahul','50','Male','Cancer','Mumbai'),
(104,'Priya','28','Female','Asthma','Delhi'),
(105,'Vikram','39','Male','Diabetes','Bengaluru');

Insert into gene_mutations values
(1,'101','BRCA1','Deletion','8.5'),
(2,'102','TP53','Missense','9.2'),
(3,'103','INS','Duplication','5.1'),
(4,'104','EGFR','Missense','7.8'),
(5,'105','IL4','Insertion','4.2'),
(6,'106','PPARy','Deletion','6.5');

Insert into treatments values
(201,'101','Chemotherapy','250000','2025'),
(202,'102','Metformin','15000','2024'),
(203,'103','Immunotherapy','400000','2025'),
(204,'104','Inhaler','5000','2024'),
(205,'105','Insulin','20000','2025');

Insert into patients_1 values
(101,'Aarav','Cancer','Hyderabad'),
(102,'Sneha','Diabetes','Chennai'),
(103,'Rahul','Asthma','Mumbai'),
(104,'Priya','Cancer','Delhi'),
(105,'Vikram','Diabetes','Bengaluru');

Insert into lab_reports values
(201,'101','CBC','Normal'),
(202,'102','HbA1c','High'),
(203,'103','Spirometry','Low'),
(204,'104','MRI','Abnormal'),
(205,'105','Glucose','High');

Insert into medications values
(301,'101','Cisplatin','50mg'),
(302,'102','Metformin','500mg'),
(303,'103','Salbutamol','2mg'),
(304,'104','Paciltaxel','100mg'),
(305,'105','Insulin','10 units');

Insert into doctors values
(401,'Dr.Sharma','Oncology'),
(402,'Dr.Meena','Endocrinology'),
(403,'Dr.Rao','Pulmonology');

Insert into appointments values
(501,'101','401','2025-01-10'),
(502,'102','402','2025-01-12'),
(503,'103','403','2025-01-15'),
(504,'104','401','2025-01-18'),
(505,'105','402','2025-01-20');