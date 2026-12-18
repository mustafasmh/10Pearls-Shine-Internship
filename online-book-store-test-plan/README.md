# Assignment 2: Test Plan and Test Cases (Online Book Store)

QA test planning, test case design, execution and reporting for the Online Book Store, based on the requirements from [Assignment 1](../online-book-store-requirements/README.md).

| Field | Value |
|---|---|
| Prepared by | Sayed Mustafa Hussain, QA Intern |
| Date | 14 December 2026 |
| Test management tool | Testworthy |

## Submission

| Required item | File |
|---|---|
| Test plan document | [test-plan.md](test-plan.md) and [test-plan.docx](test-plan.docx) (Word) |
| Test cases | [test-cases.md](test-cases.md) (readable), [testworthy/test-cases-import.csv](testworthy/test-cases-import.csv) (Testworthy CSV) |
| Test execution results (CSV) | [execution/test-execution-results.csv](execution/test-execution-results.csv) |
| Test execution report | [execution/test-execution-report.md](execution/test-execution-report.md) and [.docx](execution/test-execution-report.docx) |
| Testworthy exports | [test-cases-export.csv](testworthy/exports/test-cases-export.csv) (test cases with status, CSV) and [raw run export](testworthy/exports/test-run-R1-results-testworthy.json) (JSON from Testworthy) |
| How it was done in Testworthy | [testworthy-guide.md](testworthy-guide.md) |

## At a glance

- **40 test cases** in **8 suites**: Registration, Login and Authentication, Catalog and Details, Search, Cart, Checkout and Payment, Orders and Profile, Non-Functional.
- Each case has ID, scenario, preconditions, steps, expected result, priority, test type and linked requirement.
- **Types:** Smoke 10, Regression 29, Negative 14, Automation Candidate 16 (a case can have more than one).
- **Priority:** High 25, Medium 14, Low 1.
- **Run R1 results:** 29 Pass, 7 Fail, 4 Blocked (72.5% pass). 7 defects found, 2 of them Critical. Release not recommended until they are fixed.
- Every functional requirement FR-01 to FR-15 is covered by at least one test case (see the traceability table at the end of [test-cases.md](test-cases.md)).

## Folder structure

```
online-book-store-test-plan/
├── README.md
├── test-plan.md / test-plan.docx        # High-level test plan
├── test-cases.md                        # All test cases, grouped by suite
├── testworthy-guide.md                  # Project, suites, import, run, export in Testworthy
├── testworthy/
│   ├── test-cases-import.csv            # Import file for Testworthy
│   └── exports/                         # Real exports from Testworthy
└── execution/
    ├── test-execution-results.csv       # Status of every case in run R1
    └── test-execution-report.md / .docx # Execution summary report
```
