# SQLite Examination with FQLite

## Overview

In February 2026, I used FQLite to examine a course-provided SQLite database and export a table for a digital forensics assignment.

## Objective

Inspect database properties, examine table contents, and document the examination process.

## Tools and Evidence

- FQLite
- Project_12-4_Report.sqlite
- Examiner notes
- Exported CSV results

## Activities Completed

1. Opened the supplied SQLite database in FQLite.
2. Recorded its file size, page count, and page size.
3. Examined freelist, auto-vacuum, and encoding information.
4. Located the Horse-Bookie table.
5. Exported the table to CSV.
6. Documented the examination steps and times.

## Recorded Database Properties

| Property | Recorded value |
|---|---|
| File size | 126,976 bytes |
| Number of pages | 31 |
| Page size | 4,096 bytes |
| First freelist trunk page | 0 |
| Total freelist pages | 0 |
| Auto-vacuum | Disabled |
| Database encoding | UTF-8 |

## Lessons Learned

- Database properties provide context for an examination.
- Exported records should remain traceable to their source database and table.
- CSV exports make records easier to review, but do not preserve every feature of the original database.
- A zero freelist-page count does not establish that records were never deleted.

## Scope and Limitations

This was an academic database examination. The available notes document inspection and export, but do not establish successful recovery of deleted records.

The original CSV is retained privately because it contains names, phone numbers, and account-related fields.

## Supporting Evidence

[View examiner notes](Project_12-4_Examiner_Notes.xlsx)
