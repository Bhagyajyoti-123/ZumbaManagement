-- =============================================================
--  Zumba Management System — Database Setup Script
--  Run this in MySQL Workbench or via: mysql -u root -p < db_setup.sql
-- =============================================================

-- 1. Create (or re-create) the database
DROP DATABASE IF EXISTS zumba_db;
CREATE DATABASE zumba_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE zumba_db;

-- -------------------------------------------------------------
-- 2. Batches table
-- -------------------------------------------------------------
CREATE TABLE batches (
    bid        INT          NOT NULL AUTO_INCREMENT,
    batch_name VARCHAR(100) NOT NULL,
    timing     VARCHAR(50)  NOT NULL,
    PRIMARY KEY (bid)
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- 3. Participants table
-- -------------------------------------------------------------
CREATE TABLE participants (
    pid   INT          NOT NULL AUTO_INCREMENT,
    name  VARCHAR(100) NOT NULL,
    phone VARCHAR(20)  NOT NULL,
    email VARCHAR(100) NOT NULL,
    bid   INT          NOT NULL,
    PRIMARY KEY (pid),
    CONSTRAINT fk_batch
        FOREIGN KEY (bid) REFERENCES batches(bid)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- 4. Sample seed data
-- -------------------------------------------------------------
INSERT INTO batches (batch_name, timing) VALUES
    ('Morning Batch A', '6:00 AM - 7:00 AM'),
    ('Morning Batch B', '7:00 AM - 8:00 AM'),
    ('Evening Batch A', '6:00 PM - 7:00 PM'),
    ('Evening Batch B', '7:00 PM - 8:00 PM');

INSERT INTO participants (name, phone, email, bid) VALUES
    ('Alice Johnson',  '+91 98765 43210', 'alice@example.com',  1),
    ('Bob Smith',      '+91 91234 56789', 'bob@example.com',    1),
    ('Carol Williams', '+91 87654 32109', 'carol@example.com',  2),
    ('David Brown',    '+91 76543 21098', 'david@example.com',  3),
    ('Eva Davis',      '+91 65432 10987', 'eva@example.com',    4);

-- -------------------------------------------------------------
-- 5. Verify
-- -------------------------------------------------------------
SELECT 'Batches:' AS '';
SELECT * FROM batches;

SELECT 'Participants:' AS '';
SELECT p.pid, p.name, p.phone, p.email, b.batch_name, b.timing
FROM participants p
JOIN batches b ON p.bid = b.bid
ORDER BY p.pid;
