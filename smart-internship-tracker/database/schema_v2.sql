-- ==============================================================
-- Smart Internship Tracker System — Schema v2 (Multi-user)
-- ==============================================================
-- Adds password_hash column to Students table for auth.
-- Run this AFTER the original schema.sql has been applied.
-- Usage:  mysql -u root -p < schema_v2.sql
-- ==============================================================

USE internship_tracker;

-- Add password column to Students (nullable so existing rows don't break)
ALTER TABLE Students
    ADD COLUMN IF NOT EXISTS Password_Hash VARCHAR(255) DEFAULT NULL AFTER Email;

-- Update sample students with bcrypt hash for password "password123"
-- (bcrypt hash is pre-generated; in production each user sets their own)
-- Hash of "password123" using bcrypt:
-- $2b$12$LJ3m4ys4Ey5xQe6g5p1t1OuOQHVKRM1rGqHg6T0a7UEQEX7rK.Iim
UPDATE Students SET Password_Hash = '$2b$12$LJ3m4ys4Ey5xQe6g5p1t1OuOQHVKRM1rGqHg6T0a7UEQEX7rK.Iim' WHERE Password_Hash IS NULL;

-- Make Password_Hash NOT NULL after populating existing rows
-- ALTER TABLE Students MODIFY COLUMN Password_Hash VARCHAR(255) NOT NULL;
