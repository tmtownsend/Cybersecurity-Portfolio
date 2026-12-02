# PowerShell File Enumeration and Robocopy Analysis

## Overview

I completed this digital forensics coursework in January 2026. The exercise involved examining Windows files and folders, comparing Robocopy operations, and recording examiner notes.

## Objective

Explore file visibility and copying behavior while documenting commands, output, and observations.

## Tools

- Windows PowerShell
- Get-ChildItem
- Robocopy
- Compare-Object
- Excel for examiner notes

## Activities Completed

- Examined directory contents using Force and Hidden options.
- Performed Robocopy operations using /S and /E.
- Saved directory listings from the source and destination folders.
- Compared Robocopy logs.
- Recorded examination activities and observations.

## Results

Both Robocopy logs reported 27 files copied, with zero failed files and zero mismatches.

The directory listings document file and folder attributes, including hidden items. The log comparison records differences in options, destination paths, timestamps, and transfer speeds.

Successful copy summaries alone do not establish byte-for-byte integrity. That would require comparing source and destination file hashes.

## Lessons Learned

- Hidden items require deliberate examination.
- The /S option excludes empty subdirectories, while /E includes them.
- Logs and directory listings provide complementary evidence.
- Clear examiner notes help explain what was performed and what the evidence supports.

## Review Notes

The original coursework files are preserved unchanged.

During portfolio review, I identified two documentation limitations:

- The E-switch output labeled Hidden is identical to the output labeled Force and includes non-hidden items. It should not be treated as a verified hidden-only listing.
- My examiner notes contain conflicting observations about empty-directory differences. Those observations require rechecking before drawing a firm conclusion.

## Scope

This was an academic file-copying and enumeration exercise. It was not a forensic disk acquisition or a production investigation.
