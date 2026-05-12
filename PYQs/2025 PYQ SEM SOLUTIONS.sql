/*PYQ 2025*/

CREATE TABLE PERSON(
driver_id INT PRIMARY KEY,
name VARCHAR(50),
address VARCHAR(100)
);

CREATE TABLE CAR(
license VARCHAR(50) PRIMARY KEY,
model VARCHAR(50),
year INT
);

CREATE TABLE ACCIDENT(
report_number INT PRIMARY KEY,
location VARCHAR(100),
date DATE
);

CREATE TABLE OWNS (
    driver_id INT,
    license VARCHAR(20),
    PRIMARY KEY (driver_id, license),
    FOREIGN KEY (driver_id) REFERENCES PERSON(driver_id),
    FOREIGN KEY (license) REFERENCES CAR(license)
);

CREATE TABLE PARTICIPATED (
    driver_id INT,
    license VARCHAR(50),
    report_number INT,
    damage_amount DECIMAL(10,2),

    PRIMARY KEY (driver_id, license, report_number),

    FOREIGN KEY (driver_id) REFERENCES PERSON(driver_id),
    FOREIGN KEY (license) REFERENCES CAR(license),
    FOREIGN KEY (report_number) REFERENCES ACCIDENT(report_number)
);


INSERT INTO PERSON (driver_id, name, address) VALUES
(1, 'Steve Joes', 'Varanasi'),
(2, 'Amit Sharma', 'Delhi'),
(3, 'Priya Singh', 'Mumbai'),
(4, 'Rahul Verma', 'Lucknow'),
(5, 'Pooja Gupta', 'Kolkata'),
(6, 'Ankit Jain', 'Pune'),
(7, 'Sneha Das', 'Chennai');



INSERT INTO CAR (license, model, year) VALUES
('UP65AB1234', 'Honda City', 2020),
('DL01CD5678', 'Hyundai i20', 2019),
('MH12EF9012', 'Maruti Swift', 2021),
('UP32GH3456', 'Toyota Innova', 2018),
('WB20IJ7890', 'Kia Seltos', 2022),
('TN10KL1122', 'Tata Nexon', 2023),
('MH14MN3344', 'BMW X1', 2021);



INSERT INTO ACCIDENT (report_number, date, location) VALUES
(101, '2024-01-15', 'Delhi'),
(102, '2024-03-20', 'Mumbai'),
(103, '2023-11-10', 'Lucknow'),
(104, '2022-08-05', 'Varanasi'),
(105, '2021-12-25', 'Pune'),
(106, '2020-07-18', 'Chennai'),
(107, '2024-06-30', 'Kolkata');


INSERT INTO OWNS (driver_id, license) VALUES
(1, 'UP65AB1234'), 
(2, 'DL01CD5678'),
(3, 'MH12EF9012'),
(4, 'UP32GH3456'),
(5, 'WB20IJ7890'),
(6, 'TN10KL1122'),
(7, 'MH14MN3344');


INSERT INTO PARTICIPATED
(driver_id, license, report_number, damage_amount)
VALUES
(1, 'UP65AB1234', 101, 25000), 
(1, 'UP65AB1234', 102, 40000),  
(2, 'DL01CD5678', 103, 15000),
(3, 'MH12EF9012', 104, 30000),
(4, 'UP32GH3456', 105, 50000), 
(5, 'WB20IJ7890', 106, 22000),
(2, 'DL01CD5678', 107, 35000);


SELECT COUNT(DISTINCT o.driver_id) AS total_people
FROM OWNS o
JOIN PARTICIPATED P
ON o.license=P.license
JOIN Accident A
ON A.report_number=P.report_number
WHERE EXTRACT(YEAR FROM A.date)=2024;

INSERT INTO ACCIDENT (report_number, date, location) VALUES 
(108, '2025-01-15', 'New_Delhi')

SELECT COUNT(A.report_number)
FROM ACCIDENT A
JOIN PARTICIPATED P
ON A.report_number=P.report_number
JOIN OWNS O
ON P.license=O.license
JOIN PERSON per
ON per.driver_id=o.driver_id
WHERE per.name='Steve Joes'

SELECT C.model,A.location,P.damage_amount
FROM CAR C
JOIN PARTICIPATED P
ON P.license=C.license
JOIN ACCIDENT A
ON P.report_number=A.report_number
ORDER BY P.damage_amount DESC
limit 1

SELECT COUNT(*)
FROM PERSON per
LEFT JOIN PARTICIPATED P
ON P.driver_id=per.driver_id
WHERE P.driver_id IS NULL

SELECT C.model
FROM CAR C
JOIN PARTICIPATED P
ON P.license=C.license
JOIN ACCIDENT A
ON A.report_number=P.report_number
WHERE EXTRACT(YEAR FROM NOW())-EXTRACT(YEAR FROM A.date)<=1.5


/*SET:2*/
SELECT COUNT(per.driver_id)
FROM PERSON per
JOIN OWNS O
ON O.driver_id=per.driver_id
JOIN CAR C
ON C.license=O.license
JOIN PARTICIPATED P
ON P.license=C.license
JOIN ACCIDENT A
ON P.report_number=A.report_number
WHERE EXTRACT(YEAR FROM A.date)!=2024






