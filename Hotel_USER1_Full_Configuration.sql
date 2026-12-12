-- HOTEL DATABASE PROJECT - USER1 ACCOUNT CONFIGURATION
-- Run this script while connected as SYS (SYSDBA) or another DBA account.
--
-- IMPORTANT:
-- 1. Replace CHANGE_THIS_PASSWORD with a strong password before running.
-- 2. This script creates USER1 for a fresh project database.
-- 3. It will fail if USER1 already exists. Do not run it over an existing account.
-- 4. Run this script BEFORE Hotel_USER1_FIXED.sql.
-- 5. Then connect as USER1 and run Hotel_USER1_FIXED.sql using F5 (Run Script).
--
-- This is the minimum account setup required by the objects in the
-- Hotel_USER1_FIXED.sql schema script. It is not a verified export of the
-- original USER1 account settings from the source database.

CREATE USER USER1
IDENTIFIED BY "CHANGE_THIS_PASSWORD"
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
PROFILE DEFAULT;

-- Allow USER1 to connect to the database.
GRANT CREATE SESSION TO USER1;

-- Allow USER1 to create the project's tables, views, PL/SQL objects and triggers.
GRANT CREATE TABLE TO USER1;
GRANT CREATE VIEW TO USER1;
GRANT CREATE PROCEDURE TO USER1;
GRANT CREATE TRIGGER TO USER1;

-- Allow USER1 to allocate space for project tables and indexes in USERS.
ALTER USER USER1 QUOTA UNLIMITED ON USERS;
