# Database-Project
# Role-Based Access Control System Using PostgreSQL

## Course
CSCE 4355 - Database Administration
Fall 2026

## Team Members
- Shipi Bajracharya
- Cody Jones
- Michael Aribisala

## Project Overview
This project demonstrates Role-Based Access Control
(RBAC) using PostgreSQL in a university database
environment.
The system manages access permissions for three
database roles: Administrator, Faculty, and Student.
The objective is to protect sensitive information
and prevent unauthorized database operations.

## Project Objectives
- Create a relational university database.
- Implement database tables and relationships.
- Assign permissions based on user roles.
- Prevent unauthorized database access.
- Test and verify database security.

## Tools and Technologies
- PostgreSQL
- pgAdmin 4
- SQL
- GitHub

## Prerequisites
- PostgreSQL installed
- pgAdmin 4 installed
- Access to a local PostgreSQL server
- Sufficient privileges to create databases and roles

## Database Structure

Database Name: university_rbac
Schema: public
The database contains three tables:
- Students: Stores 5 fictional student records.
- Courses: Stores 4 course records.
- Enrollments: Stores 7 enrollment records.

Primary keys, foreign keys, unique constraints,
and check constraints maintain data integrity.

## User Roles

## Administrator
- Manage database records.
- View, insert, update, and delete records.
- Manage access permissions.

## Faculty
- View student, course, and enrollment records.
- Update student grades.
- Restricted from unauthorized modifications.

## Student
- View available courses.
- Restricted from sensitive academic records.
- Cannot insert, update, or delete records.

## Setup and Execution Instructions

1. Download or clone this GitHub repository.
2. Open pgAdmin 4.
3. Connect to your PostgreSQL server.
4. Run 01_create_database.sql in the postgres database.
5. Refresh the database list.
6. Open Query Tool under university_rbac.
7. Run 02_create_tables.sql.
8. Run 03_insert_data.sql.
9. Verify the records in all three tables.
10. Run the security implementation scripts once available.
11. Perform security verification tests.

## Repository Structure

| File | Purpose |
|---|---|
| 01_create_database.sql | Database creation |
| 02_create_tables.sql | Tables and constraints |
| 03_insert_data.sql | Sample data insertion |
| 04_create_roles.sql | Role creation |
| 05_permissions.sql | Permission assignment |
| 06_security_tests.sql | Security testing |

All SQL scripts are organized in the sql folder.

## Demonstration Scenarios

- Administrator performs authorized database operations.
- Faculty views academic records and updates grades.
- Faculty is denied unauthorized modifications.
- Student successfully views course information.
- Student is denied access to restricted records.

## Expected Results

Authorized database operations should execute
successfully, while unauthorized operations should
produce permission-denied errors.

## Project Status

- Database creation: Completed
- Table creation: Completed
- Sample data insertion: Completed
- Database verification: Completed
- Security implementation: In progress
- Security testing: In progress

## References

- PostgreSQL Documentation
  https://www.postgresql.org/docs/
- pgAdmin Documentation
  https://www.pgadmin.org/docs/

## Academic Purpose

This project was developed for CSCE 4355 -
Database Administration. All student records used in this project are fictional.
