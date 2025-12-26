CREATE DATABASE IF NOT EXISTS Bai5_KetQuaHocTap;
USE Bai5_KetQuaHocTap;

CREATE TABLE Student (
    StudentID VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    SubjectID VARCHAR(10) PRIMARY KEY,
    SubjectName VARCHAR(100) NOT NULL
);

CREATE TABLE Score (
    StudentID VARCHAR(10) NOT NULL,
    SubjectID VARCHAR(10) NOT NULL,
    MidScore DECIMAL(4,2) NOT NULL,
    FinalScore DECIMAL(4,2) NOT NULL,
    PRIMARY KEY (StudentID, SubjectID),
    CHECK (MidScore BETWEEN 0 AND 10),
    CHECK (FinalScore BETWEEN 0 AND 10),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
);
