CREATE TABLE class (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    academic_year INT NOT NULL
);

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    date_of_birth DATE NOT NULL,
    class_id INT NOT NULL,
	FOREIGN KEY (class_id) REFERENCES class(class_id)
);