CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL
);

CREATE TABLE `Subject` (
    subject_id   INT PRIMARY KEY,
    subject_name VARCHAR(150) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0)
);