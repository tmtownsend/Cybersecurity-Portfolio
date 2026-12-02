# Company Database SQL Analysis

## Overview
Academic Database Analytics project using MySQL to query a sample COMPANY database containing employees, departments, projects, and work assignments.

## Tools
MySQL and MySQL Workbench.

## SQL Techniques
- Multi-table joins
- Employee-to-supervisor self-joins
- Two-level supervisor relationships
- Correlated subqueries using NOT EXISTS
- Aggregation with COUNT and SUM
- GROUP BY and HAVING
- Creating and querying a summary view

## Selected Queries and Results

### Project Summary View
Summarized employee assignments and total hours by project and department, retaining projects with more than one employee assignment. The screenshot shows six project summaries.

![Project summary view](ProjectView.png)

### Supervisor Self-Join
Identified female employees directly supervised by Franklin Wong. The sample data returned Joyce English.

![Supervisor self-join result](FemaleEmployees.png)

### Two-Level Supervisor Hierarchy
Identified employees whose supervisor reports to the employee with the specified identifier. The sample data returned five employees.

![Two-level supervisor result](Emp_Sup_SSN.png)

### Employees Without Project Assignments
Used NOT EXISTS to identify employees without matching work assignments. No employees matched in the sample data.

![Employees without project assignments](Names_NoProject.png)

### Employees Assigned to Every Project
Used nested NOT EXISTS to find employees assigned to every project. No employees matched in the sample data.

![Employees assigned to every project](RetrieveAllNamesAllProjects.png)

### Houston Project Assignments
Identified employees assigned to at least one Houston project whose department had no Houston location. The sample data returned Jennifer Wallace.

![Houston project query result](1ProjHouston.png)

## SQL Script
[View SQL queries](CompanyQueries_Module6.sql)

## Scope and Limitations
- This project uses an academic sample database.
- Screenshots document selected query results from the coursework.
- Empty result sets indicate that no records matched the query conditions.
- The SQL file contains queries and a view definition; database setup and sample data are not included.
- Re-running CREATE VIEW after the view already exists requires handling the existing view.

## Skills Demonstrated
Relational querying, hierarchical analysis, aggregation, exclusion logic, and interpretation of query results.
