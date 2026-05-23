CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL
);

CREATE TABLE `Subject` (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(150) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0)
);

CREATE TABLE Enrollment (
	enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    enroll_date DATE NOT NULL,
	UNIQUE(student_id, subject_id),
	FOREIGN KEY (student_id) REFERENCES Student(student_id),
	FOREIGN KEY (subject_id) REFERENCES `Subject`(subject_id)
);