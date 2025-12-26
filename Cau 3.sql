CREATE DATABASE IF NOT EXISTS Bai3;
USE Bai3;
CREATE TABLE Student (
    StudentID VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL
);
CREATE TABLE Subject (
    SubjectID VARCHAR(10) PRIMARY KEY,
    SubjectName VARCHAR(100) NOT NULL
);
CREATE TABLE Enrollment (
    StudentID VARCHAR(10) NOT NULL,
    SubjectID VARCHAR(10) NOT NULL,
    EnrollDate DATE NOT NULL,
    PRIMARY KEY (StudentID, SubjectID),
    FOREIGN KEY (StudentID)
        REFERENCES Student(StudentID),

    FOREIGN KEY (SubjectID)
        REFERENCES Subject(SubjectID)
);
