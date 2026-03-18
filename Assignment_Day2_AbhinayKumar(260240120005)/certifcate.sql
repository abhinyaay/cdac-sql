CREATE TABLE certificate_details(
rollno INT,
date_of_certificate DATE NOT NULL,
course VARCHAR(50),
FOREIGN KEY (rollno) REFERENCES student_master(rollno),
CHECK (course IN ('Oracle','Power BI','Azure Data Factory'))
);