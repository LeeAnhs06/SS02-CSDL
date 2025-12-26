CREATE DATABASE IF NOT EXISTS SchoolManagement_Bai2;
USE SchoolManagement_Bai2;
CREATE TABLE Student (
    StudentID VARCHAR(10) PRIMARY KEY,   
    FullName VARCHAR(100) NOT NULL        
);
CREATE TABLE Subject (
    SubjectID VARCHAR(10) PRIMARY KEY,   
    SubjectName VARCHAR(100) NOT NULL,   
    Credits INT NOT NULL,                 
    CONSTRAINT CK_Subject_Credits
    CHECK (Credits > 0)
);
