-- ==============================================================
-- Smart Internship Tracker System — Schema v3 (Employer Roles & Resumes)
-- ==============================================================
-- Adds Email and Password_Hash columns to Companies table for auth.
-- Adds Resume_Path to Students table for file uploads.
-- Usage:  mysql -u root -p < schema_v3.sql
-- ==============================================================

USE internship_tracker;

-- Add Email and Password to Companies
ALTER TABLE Companies
    ADD COLUMN IF NOT EXISTS Email VARCHAR(150) DEFAULT NULL AFTER Company_Name,
    ADD COLUMN IF NOT EXISTS Password_Hash VARCHAR(255) DEFAULT NULL AFTER Email;

-- Update sample companies with placeholder emails and bcrypt hash for password "password123"
-- Hash of "password123" using bcrypt:
-- $2b$12$LJ3m4ys4Ey5xQe6g5p1t1OuOQHVKRM1rGqHg6T0a7UEQEX7rK.Iim
UPDATE Companies SET Email = 'hr@technova.example.com', Password_Hash = '$2b$12$LJ3m4ys4Ey5xQe6g5p1t1OuOQHVKRM1rGqHg6T0a7UEQEX7rK.Iim' WHERE Company_ID = 1 AND Email IS NULL;
UPDATE Companies SET Email = 'hr@datawave.example.com', Password_Hash = '$2b$12$LJ3m4ys4Ey5xQe6g5p1t1OuOQHVKRM1rGqHg6T0a7UEQEX7rK.Iim' WHERE Company_ID = 2 AND Email IS NULL;
UPDATE Companies SET Email = 'hr@greenbyte.example.com', Password_Hash = '$2b$12$LJ3m4ys4Ey5xQe6g5p1t1OuOQHVKRM1rGqHg6T0a7UEQEX7rK.Iim' WHERE Company_ID = 3 AND Email IS NULL;
UPDATE Companies SET Email = 'hr@innoventures.example.com', Password_Hash = '$2b$12$LJ3m4ys4Ey5xQe6g5p1t1OuOQHVKRM1rGqHg6T0a7UEQEX7rK.Iim' WHERE Company_ID = 4 AND Email IS NULL;

-- Make Email and Password_Hash NOT NULL after populating existing rows (optional, but good practice if all rows are filled)
-- ALTER TABLE Companies MODIFY COLUMN Email VARCHAR(150) NOT NULL;
-- ALTER TABLE Companies MODIFY COLUMN Password_Hash VARCHAR(255) NOT NULL;

-- Add Resume_Path to Students
ALTER TABLE Students
    ADD COLUMN IF NOT EXISTS Resume_Path VARCHAR(255) DEFAULT NULL AFTER Department;
