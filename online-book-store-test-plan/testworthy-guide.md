# Testworthy Step-by-Step Guide

How to load these test cases into Testworthy, run them, and export the real report and CSV for submission. Menu names can differ slightly between Testworthy versions; the flow is the same.

## 1. Create the project
1. Sign in to Testworthy.
2. Go to **Projects** and click **Add Project** (or **New Project**).
3. Name: `Online Book Store`. Description: `QA internship Assignment 2: test cases for the Online Book Store requirements.`
4. Save.

## 2. Create the test suites
Inside the project, open **Test Cases** (or **Test Repository**) and add these 8 suites (sections):

| Suite | Name |
|---|---|
| S01 | User Registration |
| S02 | Login and Authentication |
| S03 | Browse Catalog and Book Details |
| S04 | Search Books |
| S05 | Shopping Cart |
| S06 | Checkout and Payment |
| S07 | Order Confirmation, History and Profile |
| S08 | Non-Functional (Performance, Security, Usability, Compatibility) |

Use exactly these names. The import file puts each case in a suite by the **Suite** column, so if Testworthy creates suites from the CSV you can skip this step.

## 3. Import the test cases
1. In the project's test cases page, click **Import** and choose **CSV**.
2. Upload [`testworthy/test-cases-import.csv`](testworthy/test-cases-import.csv) (UTF-8, comma separated, first row is the header, 40 cases).
3. Map the columns when asked:

| CSV column | Testworthy field |
|---|---|
| ID | Custom ID / Reference ID (or skip; Testworthy assigns its own) |
| Suite | Section / Suite |
| Title | Title |
| Preconditions | Preconditions |
| Steps | Steps (numbered lines, one step per line) |
| Expected Result | Expected Result |
| Priority | Priority (High, Medium, Low) |
| Type | Type (Smoke; Regression; Negative; Automation Candidate) |
| References | References / Requirements |

4. If Testworthy only accepts one value for **Type**, map it to a custom text field (or Tags) instead, so cases with two types keep both.
5. Finish the import and check that each suite shows the right number of cases: S01 4, S02 6, S03 5, S04 4, S05 6, S06 6, S07 4, S08 5.

If the import fails, open the CSV in Excel or Google Sheets, check the column the error mentions, save again as CSV UTF-8, and retry. If import is not available on your plan, add the cases by hand from [test-cases.md](test-cases.md).

## 4. Create and execute the test run
1. Go to **Test Runs** and click **Add Test Run**.
2. Name: `R1 - Online Book Store v1.0 Cycle 1`. Select **all test cases** (all 8 suites). Assign to yourself. Save.
3. Open the run and go through each case. For each one, set the status and add a short comment with the actual result:
   - **Pass**: behaved as expected.
   - **Fail**: did not match the expected result. Add the defect ID (for example `BUG-006`) and what actually happened.
   - **Blocked**: could not be executed. Add the reason (for example `ENV-01 email sandbox down`).
4. Use [`execution/test-execution-results.csv`](execution/test-execution-results.csv) as your reference: it lists the status and actual result for every case (29 Pass, 7 Fail, 4 Blocked).

## 5. Generate and download the execution report
1. Open the run (or go to **Reports**).
2. Generate the run summary or execution report for `R1 - Online Book Store v1.0 Cycle 1`.
3. Download it (PDF or CSV, whichever Testworthy offers).
4. Save it in this repository as `online-book-store-test-plan/testworthy/exports/test-execution-report-testworthy.pdf` (or `.csv`).

## 6. Export the test cases with results as CSV
1. From the run or the test cases page, click **Export** and choose **CSV**.
2. Make sure the export includes: Test Case ID, Title, Steps, Expected Result, Status (and Priority, Type, Suite if offered).
3. Save it as `online-book-store-test-plan/testworthy/exports/test-cases-export.csv`.

## 7. Upload to GitHub
1. Open the repository on GitHub and go to `online-book-store-test-plan/testworthy/`.
2. Click **Add file > Upload files**, create the `exports` folder by typing `exports/` before the file names, and drop in the two exported files.
3. Commit to `main` and submit the repository link.
