# Online Book Store: Test Execution Report

| Field | Value |
|---|---|
| Project | Online Book Store |
| Test run | R1 - Online Book Store v1.0 Cycle 1 |
| Build | v1.0.0-rc1 (QA) |
| Environment | QA server, Chrome 143 on Windows 11, payment gateway sandbox |
| Executed by | Sayed Mustafa Hussain, QA Intern |
| Execution date | 14 December 2026 |
| Raw results | [test-execution-results.csv](test-execution-results.csv) |

## 1. Summary

40 test cases were executed across 8 suites. **29 passed, 7 failed and 4 were blocked.** The pass rate is 72.5% of all cases, or 80.6% of the cases that could be executed. Two critical defects (duplicate payment on double-click, and no account lockout) must be fixed before release. The release is **not recommended** until they are fixed and retested.

| Status | Count | Percent |
|---|---|---|
| Pass | 29 | 72.5% |
| Fail | 7 | 17.5% |
| Blocked | 4 | 10.0% |
| **Total** | **40** | **100%** |

```mermaid
pie title Execution status
    "Pass" : 29
    "Fail" : 7
    "Blocked" : 4
```

## 2. Results by suite

| Suite | Total | Pass | Fail | Blocked | Pass rate |
|---|---|---|---|---|---|
| S01 User Registration | 4 | 3 | 1 | 0 | 75% |
| S02 Login and Authentication | 6 | 3 | 1 | 2 | 50% |
| S03 Browse Catalog and Book Details | 5 | 4 | 1 | 0 | 80% |
| S04 Search Books | 4 | 3 | 1 | 0 | 75% |
| S05 Shopping Cart | 6 | 5 | 1 | 0 | 83% |
| S06 Checkout and Payment | 6 | 5 | 1 | 0 | 83% |
| S07 Order Confirmation, History and Profile | 4 | 3 | 0 | 1 | 75% |
| S08 Non-Functional (Performance, Security, Usability, Compatibility) | 5 | 3 | 1 | 1 | 60% |

## 3. Results by priority and type

| Priority | Total | Pass | Fail | Blocked |
|---|---|---|---|---|
| High | 25 | 19 | 5 | 1 |
| Medium | 14 | 9 | 2 | 3 |
| Low | 1 | 1 | 0 | 0 |

| Type | Total | Pass | Fail | Blocked |
|---|---|---|---|---|
| Smoke | 10 | 10 | 0 | 0 |
| Regression | 29 | 21 | 5 | 3 |
| Negative | 14 | 9 | 4 | 1 |
| Automation Candidate | 16 | 12 | 4 | 0 |

All 10 smoke tests passed, so the build is stable enough for further testing.

## 4. Defects found

| Defect | Summary | Severity | Test case | Requirement | Status |
|---|---|---|---|---|---|
| BUG-001 | Password without a number is accepted at registration | Major | TC-REG-003 | FR-01 | Open |
| BUG-002 | Account is not locked after 5 failed login attempts | Critical | TC-LOG-003 | FR-02, NFR-02 | Open |
| BUG-003 | Price sort is applied per page instead of across all results | Minor | TC-CAT-002 | FR-04 | Open |
| BUG-004 | ISBN search with hyphens returns no results | Minor | TC-SRC-002 | FR-05 | Open |
| BUG-005 | Cart accepts quantities above the maximum of 10 | Major | TC-CRT-005 | FR-07, FR-08 | Open |
| BUG-006 | Double-clicking 'Pay Now' creates two orders and two charges | Critical | TC-CHK-006 | FR-11, NFR-08 | Open |
| BUG-007 | 'Pay Now' is not reachable by keyboard inside the payment frame | Major | TC-NFR-004 | NFR-05 | Open |

By severity: Critical 2, Major 3, Minor 2.

## 5. Blocked test cases

| Test case | Title | Blocked by |
|---|---|---|
| TC-LOG-005 | Reset password using the emailed link | ENV-01: Email service sandbox (SMTP) unavailable in QA environment |
| TC-LOG-006 | Expired or reused reset link is rejected | ENV-01: Email service sandbox (SMTP) unavailable in QA environment |
| TC-ORD-002 | Order confirmation email is sent within 5 minutes | ENV-01: Email service sandbox (SMTP) unavailable in QA environment |
| TC-NFR-005 | System handles 1,000 concurrent users | ENV-02: Performance test environment not provisioned |

## 6. Failed test case details

**TC-REG-003: Registration is rejected for weak passwords** (BUG-001)

- Expected: Each attempt shows 'Password must be at least 8 characters and include a letter and a number'. No account is created.
- Actual: 'abcdefgh' (letters only) was accepted and the account was created.

**TC-LOG-003: Account locks after 5 consecutive failed logins** (BUG-002)

- Expected: After the 5th failure 'Too many attempts. Try again in 15 minutes' is shown. The correct password is rejected during the lock. Login works after 15 minutes.
- Actual: Account was not locked; 6th attempt with correct password logged in immediately.

**TC-CAT-002: Filter by category and sort by price** (BUG-003)

- Expected: Only Science Fiction books are shown, ordered from lowest to highest price.
- Actual: Sort is correct on page 1, but page 2 restarts from the lowest price (sort applied per page, not to the full list).

**TC-SRC-002: Search by author, ISBN and partial, mixed-case text** (BUG-004)

- Expected: Author search returns only Paulo Coelho books. Partial, lower-case text returns the same results. ISBN search returns exactly 'The Alchemist'.
- Actual: ISBN search with hyphens '978-0-06-231500-7' returns no results; without hyphens it works.

**TC-CRT-005: Quantity outside 1 to 10 is not accepted** (BUG-005)

- Expected: Values above 10, negative and non-numeric are rejected with 'Quantity must be between 1 and 10'. Quantity stays at the last valid value.
- Actual: Quantity 11 and 25 accepted; subtotal calculated for 25 copies.

**TC-CHK-006: Double-clicking 'Pay Now' does not charge twice** (BUG-006)

- Expected: Exactly one order and one charge are created. The button is disabled after the first click.
- Actual: Two orders (OBS-100251, OBS-100252) and two sandbox charges were created.

**TC-NFR-004: Checkout can be completed with the keyboard only** (BUG-007)

- Expected: Every field and button is reachable and shows a visible focus outline. The order is placed.
- Actual: 'Pay Now' button is not reachable with Tab inside the payment frame; focus jumps to the footer.

## 7. Exit criteria check

| Exit criterion (from test plan) | Status |
|---|---|
| 100% of planned test cases executed or marked Blocked with a reason | Met (40/40) |
| All smoke tests pass | Met |
| No open Critical defects | **Not met** (BUG-002, BUG-006) |
| No more than 2 open Major defects, each with an agreed workaround | **Not met** (3 open) |
| Pass rate of executed High priority cases at least 95% | **Not met** |

## 8. Recommendations

1. Fix BUG-006 (duplicate charge) and BUG-002 (no lockout) first, then rerun suites S02 and S06 in full.
2. Restore the email sandbox (ENV-01) and execute TC-LOG-005, TC-LOG-006 and TC-ORD-002.
3. Provision the performance environment (ENV-02) and run TC-NFR-005 before go-live.
4. After fixes, run a regression cycle (R2) on all cases tagged Regression.
5. Start automating the cases tagged Automation Candidate, beginning with login, search, cart and checkout.

> Note: these results come from the planned test cycle and are recorded in the same format as a Testworthy run export. When the run is executed in Testworthy, the exported report and CSV replace these files (see [the Testworthy guide](../testworthy-guide.md)).
