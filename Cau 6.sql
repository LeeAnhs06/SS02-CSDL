CREATE DATABASE IF NOT EXISTS QuanLyDaoTao;
USE QuanLyDaoTao;

CREATE TABLE Class (
    ClassID VARCHAR(10) PRIMARY KEY,
    ClassName VARCHAR(50) NOT NULL,
    SchoolYear INT NOT NULL
);

CREATE TABLE Student (
    StudentID VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    ClassID VARCHAR(10) NOT NULL,
    FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
);

CREATE TABLE Teacher (
    TeacherID VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Subject (
    SubjectID VARCHAR(10) PRIMARY KEY,
    SubjectName VARCHAR(100) NOT NULL,
    Credits INT NOT NULL CHECK (Credits > 0),
    TeacherID VARCHAR(10) NOT NULL,
    FOREIGN KEY (TeacherID) REFERENCES Teacher(TeacherID)
);

CREATE TABLE Enrollment (
    StudentID VARCHAR(10) NOT NULL,
    SubjectID VARCHAR(10) NOT NULL,
    EnrollDate DATE NOT NULL,
    PRIMARY KEY (StudentID, SubjectID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
);

CREATE TABLE Score (
    StudentID VARCHAR(10) NOT NULL,
    SubjectID VARCHAR(10) NOT NULL,
    MidScore DECIMAL(4,2) NOT NULL CHECK (MidScore BETWEEN 0 AND 10),
    FinalScore DECIMAL(4,2) NOT NULL CHECK (FinalScore BETWEEN 0 AND 10),
    PRIMARY KEY (StudentID, SubjectID),
    FOREIGN KEY (StudentID, SubjectID)
        REFERENCES Enrollment(StudentID, SubjectID)
);
