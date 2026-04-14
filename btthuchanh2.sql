create database BTVN_SS2;

use BTVN_SS2;

CREATE TABLE Persons (
    personId INT NOT NULL PRIMARY KEY,
    lastName VARCHAR(255) NOT NULL,
    firstName VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    city VARCHAR(255)
);


CREATE TABLE hobbies (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    personId INT,
    
    -- Kiểm tra độ dài tên sở thích bằng hàm LENGTH()
    CONSTRAINT CHK_HobbyName CHECK (LENGTH(name) > 4),
    
    -- Cài đặt khóa ngoại liên kết tới bảng Persons
    CONSTRAINT FK_Hobbies_Persons FOREIGN KEY (personId) REFERENCES Persons(personId)
);
ALTER TABLE Persons
ADD phone VARCHAR(20);

ALTER TABLE Persons
DROP COLUMN city;