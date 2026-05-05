CREATE DATABASE SS10;
USE SS10;

CREATE TABLE Pharmacy_Inventory (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

DELIMITER $$

CREATE PROCEDURE InsertPharmacyData()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 200000 DO
        INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity)
        VALUES (
            CASE 
                WHEN i % 5 = 0 THEN 'Paracetamol'
                WHEN i % 5 = 1 THEN 'Aspirin'
                WHEN i % 5 = 2 THEN 'Amoxicillin'
                WHEN i % 5 = 3 THEN 'Vitamin C'
                ELSE 'Ibuprofen'
            END,
            CONCAT('BATCH_', i),
            DATE_ADD('2025-01-01', INTERVAL (i % 1000) DAY),
            FLOOR(RAND() * 1000)
        );

        SET i = i + 1;
    END WHILE;
END $$

DELIMITER ;


CALL InsertPharmacyData();

EXPLAIN 
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-12-31';

CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);

-- Test lại
EXPLAIN 
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-12-31';

DROP INDEX idx_drug_name ON Pharmacy_Inventory;
DROP INDEX idx_expiry_date ON Pharmacy_Inventory;

CREATE INDEX idx_drug_expiry 
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN 
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-12-31';

EXPLAIN
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%para%';

EXPLAIN
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Para%';

ALTER TABLE Pharmacy_Inventory 
ADD FULLTEXT idx_fulltext_drug (Drug_Name);

EXPLAIN
SELECT * 
FROM Pharmacy_Inventory
WHERE MATCH(Drug_Name) AGAINST('para');

EXPLAIN
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol';

EXPLAIN
SELECT * 
FROM Pharmacy_Inventory
WHERE Expiry_Date < '2026-12-31';