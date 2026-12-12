-- HOTEL RESERVATION DATABASE - MANAGER CONFIGURATION
-- Run as SYS or an authorized DBA.
-- Replace CHANGE_THIS_PASSWORD before execution.
-- Review existing account/role first; CREATE statements fail
-- if MANAGER_USER or MANAGER_ROLE already exists.

CREATE ROLE MANAGER_ROLE;

GRANT CREATE SESSION TO MANAGER_ROLE;
GRANT CREATE USER TO MANAGER_ROLE;
GRANT ALTER USER TO MANAGER_ROLE;
GRANT GRANT ANY PRIVILEGE TO MANAGER_ROLE;

CREATE USER MANAGER_USER
IDENTIFIED BY "CHANGE_THIS_PASSWORD"
DEFAULT TABLESPACE USERS
PROFILE DEFAULT;

GRANT MANAGER_ROLE TO MANAGER_USER;

-- Based on the supplied DBA_* output:
-- MANAGER_USER was OPEN, used USERS as default tablespace,
-- and had MANAGER_ROLE. MANAGER_ROLE had the four privileges above.
-- SYS also had MANAGER_ROLE with ADMIN OPTION in the source output;
-- this script intentionally does not change SYS grants.
