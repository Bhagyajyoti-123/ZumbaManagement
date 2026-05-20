-- ============================================================
--  Zumba Management System  –  Database Setup Script
--  Run this in MySQL Workbench or the MySQL CLI BEFORE
--  starting the application.
-- ============================================================

-- 1. Create and select the database
CREATE DATABASE IF NOT EXISTS zumba_db;
USE zumba_db;

-- 2. Batch table
CREATE TABLE IF NOT EXISTS batch (
    bid        INT          PRIMARY KEY,
    batch_name VARCHAR(100) NOT NULL,
    timing     VARCHAR(50)  NOT NULL
);

-- 3. Participant table (bid is a foreign key to batch)
CREATE TABLE IF NOT EXISTS participant (
    pid   INT          PRIMARY KEY,
    name  VARCHAR(100) NOT NULL,
    phone VARCHAR(20)  NOT NULL,
    email VARCHAR(100) NOT NULL,
    bid   INT,
    CONSTRAINT fk_batch FOREIGN KEY (bid) REFERENCES batch(bid)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- 4. Sample data (optional – delete if not needed)
INSERT IGNORE INTO batch VALUES
    (1, 'Morning Batch A', 'Morning 6:00 AM'),
    (2, 'Morning Batch B', 'Morning 7:00 AM'),
    (3, 'Evening Batch A', 'Evening 6:00 PM');

INSERT IGNORE INTO participant VALUES
    (1001, 'Alice Kumar',  '+91 98000 11111', 'alice@example.com',  1),
    (1002, 'Bob Sharma',   '+91 98000 22222', 'bob@example.com',    2),
    (1003, 'Carol Singh',  '+91 98000 33333', 'carol@example.com',  3);

-- Verify
SELECT * FROM batch;
SELECT * FROM participant;
