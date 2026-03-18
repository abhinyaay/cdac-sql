CREATE TABLE first_attempt_grades(
rollno INT,
subject VARCHAR(50),
grade CHAR(1),
CHECK (grade IN ('A','B')),
FOREIGN KEY (rollno,subject)
REFERENCES first_attempt_marks(rollno,subject)
);