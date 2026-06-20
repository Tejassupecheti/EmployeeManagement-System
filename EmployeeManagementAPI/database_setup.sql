CREATE DATABASE IF NOT EXISTS EmployeeManagementDB;

CREATE USER IF NOT EXISTS 'emp_app'@'localhost' IDENTIFIED BY 'emp_app@123';
GRANT ALL PRIVILEGES ON EmployeeManagementDB.* TO 'emp_app'@'localhost';
FLUSH PRIVILEGES;

USE EmployeeManagementDB;

CREATE TABLE IF NOT EXISTS Department (
    DepartmentId INT NOT NULL AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL,
    Description VARCHAR(500) NULL,
    PRIMARY KEY (DepartmentId),
    UNIQUE KEY UX_Department_DepartmentName (DepartmentName)
);

CREATE TABLE IF NOT EXISTS Employee (
    EmployeeId INT NOT NULL AUTO_INCREMENT,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(255) NOT NULL,
    Phone VARCHAR(30) NULL,
    Salary DECIMAL(12, 2) NOT NULL,
    HireDate DATE NOT NULL DEFAULT (CURRENT_DATE),
    DepartmentId INT NOT NULL,
    PRIMARY KEY (EmployeeId),
    UNIQUE KEY UX_Employee_Email (Email),
    KEY IX_Employee_DepartmentId (DepartmentId),
    CONSTRAINT FK_Employee_Department
        FOREIGN KEY (DepartmentId)
        REFERENCES Department (DepartmentId)
        ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS Users (
    UserId INT NOT NULL AUTO_INCREMENT,
    Username VARCHAR(100) NOT NULL,
    Email VARCHAR(255) NOT NULL,
    PasswordHash VARCHAR(255) NOT NULL,
    Role VARCHAR(50) NOT NULL DEFAULT 'User',
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (UserId),
    UNIQUE KEY UX_Users_Username (Username),
    UNIQUE KEY UX_Users_Email (Email)
);

INSERT INTO Department (DepartmentName, Description)
VALUES
    ('Human Resources', 'Handles employee relations and hiring.'),
    ('Engineering', 'Builds and maintains software systems.'),
    ('Finance', 'Manages payroll and company finances.')
ON DUPLICATE KEY UPDATE Description = VALUES(Description);
