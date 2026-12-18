# Testworthy Step-by-Step Guide

How to load these test cases into Testworthy, run them, and export the real report and CSV for submission. Menu names can differ slightly between Testworthy versions; the flow is the same.

## 1. Create the project
1. Sign in to Testworthy.
2. Go to **Projects** and click **Add Project** (or **New Project**).
3. Name: `Online Book Store`. Description: `QA internship Assignment 2: test cases for the Online Book Store requirements.`
4. Save.

## 2. Test suites and sections
You don't need to create suites by hand. The import creates them from the CSV by name (or reuses ones that already exist):

| Suite | Sections |
|---|---|
| User Registration | Positive scenarios, Negative scenarios |
| Login and Authentication | Positive scenarios, Negative scenarios |
| Browse Catalog and Book Details | Positive scenarios, Negative scenarios |
| Search Books | Positive scenarios, Negative scenarios |
| Shopping Cart | Positive scenarios, Negative scenarios |
| Checkout and Payment | Positive scenarios, Negative scenarios |
| Order Confirmation, History and Profile | Positive scenarios |
| Non-Functional (Performance, Security, Usability, Compatibility) | Positive scenarios |

## 3. Import the test cases
1. In the project, click **Import Excel** (top right).
2. Upload [`testworthy/test-cases-import.csv`](testworthy/test-cases-import.csv) and click **Import**. It has 40 cases.
3. The file uses Testworthy's required columns: **Suite, Section, Title, Description, Preconditions, Steps**, plus Expected Result, Priority, Type and References.
   - **Priority** uses Testworthy's values: critical (High priority Smoke cases), high, medium, low.
   - **Type** uses Testworthy's values: functional, regression, security, performance, usability.
   - Testworthy's Type field has no Smoke, Negative or Automation Candidate option, so the assignment classification is kept in two places: the **Description** of every case (`Test Type: Smoke; Automation Candidate`), and the **Section** (Positive or Negative scenarios). The test case ID is at the start of each **Title** (for example `TC-CHK-006: ...`) so it shows up in exports.
4. Check the totals: User Registration 4, Login and Authentication 6, Browse Catalog 5, Search 4, Shopping Cart 6, Checkout 6, Orders and Profile 4, Non-Functional 5.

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
