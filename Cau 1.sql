CREATE DATABASE SchoolManagement;
USE SchoolManagement;
CREATE TABLE Class (
    ClassID VARCHAR(10) PRIMARY KEY,
    ClassName VARCHAR(50) NOT NULL,
    SchoolYear INT NOT NULL
);
CREATE TABLE Student (
    StudentID VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE NOT NULL,
    ClassID VARCHAR(10) NOT NULL,

    CONSTRAINT FK_Student_Class
    FOREIGN KEY (ClassID)
    REFERENCES Class(ClassID)
);
