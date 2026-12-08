CREATE TABLE Doctor(id NUMBER PRIMARY KEY,
					name varchar(255) NOT NULL,
					salary number);

CREATE TABLE Patient(id NUMBER PRIMARY KEY,
					name varchar(255) NOT NULL,
					age number);


CREATE TABLE Doctor_patient(doctor_id NUMBER NOT NULL,
							patient_id NUMBER NOT NULL,
							CONSTRAINT doctorFK FOREIGN KEY (doctor_id) REFERENCES Doctor(id),
							CONSTRAINT patientFK FOREIGN KEY(patient_id) REFERENCES Patient(id),
							CONSTRAINT doctor_patient_uk UNIQUE(doctor_id , patient_id) );