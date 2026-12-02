# Android Calendar Analysis with Andriller

## Overview

In February 2026, I used Andriller Community Edition to process a course-provided Android backup and generate a calendar report for a digital forensics assignment.

## Objective

Extract calendar artifacts from an Android backup and document the processing steps and outputs.

## Tools and Evidence

- Andriller CE 3.6.3
- Course-provided Android acquisition TAR archive
- Android calendar database: calendar.db
- Examiner notes and extraction log

## Activities Completed

1. Opened the supplied TAR archive in Andriller.
2. Processed the backup to extract and decode calendar data.
3. Reviewed the generated HTML report.
4. Saved a PDF copy of the calendar report.
5. Recorded the examination steps in examiner notes.

## Results

The processing log records:

- Extraction from the supplied backup
- Decoding of apps/com.android.providers.calendar/db/calendar.db
- Use of AndroidCalendarDecoder
- Generation of HTML and XLSX reports
- Completion of processing

The calendar report contains fields such as event titles, descriptions, start and end times, and account information.

## Lessons Learned

- Application databases can contain useful investigative artifacts.
- Processing logs help document how reports were generated.
- Timezone settings matter when interpreting calendar timestamps.
- Calendar entries require corroboration and do not prove that an event occurred or that a person attended.

## Scope and Limitations

This was an academic examination of a supplied backup. It did not involve acquiring data directly from a physical phone.

The original calendar report is retained privately because it includes account information.

## Supporting Evidence

The extraction log documents the processing workflow.
