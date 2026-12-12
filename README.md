# Hotel Reservation Database Management System

A database project implemented with Oracle Database and Oracle SQL Developer using SQL and PL/SQL.

## Requirements

- Oracle Database.
- Oracle SQL Developer.
- A DBA connection (`SYS AS SYSDBA`) for creating database users and roles.
- The Oracle `USERS` and `TEMP` tablespaces must exist.
- Run all scripts in the same Oracle database service / PDB.

## Project files

| File | Purpose |
|---|---|
| `Hotel_USER1_Full_Configuration.sql` | Creates `USER1` and grants the system privileges and tablespace quota needed to build the schema. |
| `Hotel_USER1_FINAL.sql` | Creates the hotel tables, sample records, views, constraints, trigger, procedure, and functions. |
| `Hotel_USER2_Full_Configuration.sql` | Creates `USER2` and grants its object privileges on `USER1` objects. |
| `Hotel_Manager_Full_Configuration.sql` | Creates `MANAGER_ROLE` and `MANAGER_USER`, then grants the role to the manager account. |

## Installation and execution order

**Important:** These scripts are for a fresh project setup. Do not run them over an existing installation without first checking/dropping the existing users, roles, and objects.

### 1. Create USER1

1. Open Oracle SQL Developer.
2. Connect to the target database/PDB as `SYS AS SYSDBA` (or another DBA account).
3. Open `Hotel_USER1_Full_Configuration.sql`.
4. Replace `CHANGE_THIS_PASSWORD` with a password of your choice.
5. Execute using **F5 (Run Script)**.

### 2. Create the hotel schema

1. Create a new SQL Developer connection for `USER1`, using the password chosen in step 1 and the same database service/PDB.
2. Connect as `USER1`.
3. Open `Hotel_USER1_FINAL.sql`.
4. Execute using **F5 (Run Script)**.
5. Check that the tables and views were created and that the sample data is visible.

### 3. Create USER2 and grant access

1. Return to the `SYS AS SYSDBA` connection to the same database/PDB.
2. Open `Hotel_USER2_Full_Configuration.sql`.
3. Replace `CHANGE_THIS_PASSWORD` with a password of your choice.
4. Execute using **F5 (Run Script)**.

This step must happen after step 2 because the grants refer to objects owned by `USER1`.

### 4. Create the manager account and role

1. Still connected as `SYS AS SYSDBA`, open `Hotel_Manager_Full_Configuration.sql`.
2. Replace `CHANGE_THIS_PASSWORD` with a password of your choice.
3. Execute using **F5 (Run Script)**.

### 5. Verify the installation

- Connect as `USER1` and inspect the tables and views.
- Connect as `USER2` and test only the operations allowed by its grants.
- Connect as `MANAGER_USER` to verify that the account can log in and has `MANAGER_ROLE`.

## Notes and troubleshooting

- Use **F5**, not Ctrl+Enter, to run the complete scripts.
- Replace every `CHANGE_THIS_PASSWORD` placeholder before execution. Never commit real passwords to GitHub.
- All connections must point to the same Oracle database service/PDB; otherwise users and schemas may not see each other's objects.
- The scripts use fixed account and role names. `CREATE USER` or `CREATE ROLE` will fail if those names already exist.
- `Hotel_USER1_FINAL.sql` is intended to run once in a clean `USER1` schema. Re-running it will fail because the tables and other objects already exist.
- The views are derived from the base tables; no direct inserts into the views are required.
- The manager role includes powerful privileges (`CREATE USER`, `ALTER USER`, and `GRANT ANY PRIVILEGE`) to reflect the supplied project setup. This is suitable only for a controlled academic environment, not a least-privilege production deployment.

## Technologies

- Oracle Database
- Oracle SQL Developer
- SQL
- PL/SQL
