# Online Book Store: High-Level Test Plan

| Field | Value |
|---|---|
| Project | Online Book Store (e-commerce web application) |
| Document type | High-Level Test Plan |
| Version | 1.0 |
| Prepared by | Sayed Mustafa Hussain, QA Intern |
| Date | 14 December 2026 |
| Based on | [Requirement Analysis (Assignment 1)](../online-book-store-requirements/README.md), FR-01 to FR-15 and NFR-01 to NFR-08 |
| Test management tool | Testworthy |

---

## 1. Introduction

### 1.1 Purpose
This plan describes how the Online Book Store will be tested before its first release. It defines what will be tested, how, in which environment, by whom, when testing can start and stop, the main risks, and what will be delivered at the end.

### 1.2 Product overview
The Online Book Store is a web application where visitors browse and search a catalog of books, view book details, add books to a cart, and registered customers check out and pay by card. Customers can also manage their account and see their order history. Payments go through an external PCI DSS gateway, and emails (welcome, password reset, order confirmation) go through an external email service.

### 1.3 Approach in short
Testing is manual, requirement based and risk based. Every functional requirement has at least one positive test case, and every high-risk area (login, cart, checkout, payment) also has negative test cases. Test cases are kept in Testworthy, grouped into suites by feature, and executed in test runs. Results and defects are reported after each cycle.

---

## 2. Scope of Testing

### 2.1 In scope

| Area | Requirements | Test suite |
|---|---|---|
| User registration | FR-01 | S01 User Registration |
| Login, logout, account lock, password reset | FR-02, FR-03 | S02 Login and Authentication |
| Browse catalog, filters, sorting, book details | FR-04, FR-06, FR-15 (visibility only) | S03 Browse Catalog and Book Details |
| Search by title, author, category, ISBN | FR-05 | S04 Search Books |
| Add, update, remove cart items, cart persistence | FR-07, FR-08, FR-09 | S05 Shopping Cart |
| Checkout, shipping, payment success and failure | FR-10, FR-11 | S06 Checkout and Payment |
| Order confirmation, email, order history, profile | FR-12, FR-13, FR-14 | S07 Order Confirmation, History and Profile |
| Performance, security, accessibility, compatibility, reliability | NFR-01, NFR-02, NFR-05, NFR-06, NFR-07, NFR-08 | S08 Non-Functional |

### 2.2 Out of scope
- E-books, audiobooks, wishlists, review submission, coupons, gift cards, returns and refunds (out of scope in the requirements).
- Full administrator back-office testing. Only the customer-facing effect of FR-15 (deactivated books are hidden) is tested.
- Internal testing of the payment gateway and email service. They are treated as third-party systems and only the integration is tested.
- Formal 30-day uptime measurement (NFR-03) and backup restore drills (part of NFR-08). These are owned by the operations team.
- Multi-language and multi-currency.

---

## 3. Testing Objectives

1. Verify that every functional requirement FR-01 to FR-15 works as described in its acceptance criteria.
2. Confirm the core purchase flow works end to end: browse or search, view details, add to cart, check out, pay, receive confirmation.
3. Make sure invalid input and failure paths (wrong password, weak password, declined card, out-of-stock, invalid quantity) are handled with clear messages and no data loss.
4. Check key quality attributes: page load within 3 s, HTTPS and session timeout, keyboard accessibility, responsive layout, no duplicate orders or charges.
5. Find, log and track defects with clear steps, severity and priority.
6. Classify test cases (Smoke, Regression, Negative, Automation Candidate) so the right subset can be rerun quickly on each build and later automated.
7. Give stakeholders a clear go or no-go recommendation through the test execution report.

---

## 4. Test Environment

| Item | Details |
|---|---|
| Application | Online Book Store v1.0.0-rc1 deployed on the QA server (https://qa.bookstore.example.com) |
| Operating systems | Windows 11, macOS 15, Android 15, iOS 18 |
| Browsers | Latest two versions of Chrome, Firefox, Safari and Edge (NFR-07). Primary: Chrome on Windows 11 |
| Screen sizes | 360 px (mobile), 768 px (tablet), 1366 px and 1920 px (desktop) |
| Payment | Payment gateway in sandbox mode with test cards (approved 4242 4242 4242 4242, declined 4000 0000 0000 0002) |
| Email | Email service sandbox with a shared test mailbox |
| Test data | Seeded catalog of at least 10,000 books in several categories; books with 0, 1 and 15 copies in stock; test users ali.khan@example.com and others; one deactivated book |
| Network | Normal office network, plus Chrome DevTools throttling to 10 Mbps for performance checks |
| Tools | Testworthy (test cases, runs, reports), Chrome DevTools and Lighthouse, axe DevTools (accessibility), OWASP ZAP (basic security scan), JMeter (load), Jira or GitHub Issues (defects), Microsoft Word or Google Docs (documents) |

---

## 5. Testing Types

| Type | What it covers here | Requirements |
|---|---|---|
| Smoke testing | A quick check on each new build that registration, login, browse, search, details, add to cart, checkout and confirmation work. If smoke fails, the build is rejected. | Core FRs |
| Functional testing | Each feature tested against its acceptance criteria with valid data. | FR-01 to FR-15 |
| Negative testing | Invalid, empty, boundary and malicious input; failure paths like declined payment and out-of-stock. | FR-01, FR-02, FR-05, FR-07, FR-10, FR-11 |
| Regression testing | Re-running the Regression-tagged cases after every fix or new build to make sure nothing that worked is broken. | All |
| Integration testing | Store with payment gateway and email service. | FR-11, FR-12, FR-03 |
| End-to-end testing | Full customer journey from homepage to order confirmation. | WF-01 to WF-04 |
| UI and usability testing | Layout, messages next to fields, step count in checkout. | NFR-04 |
| Accessibility testing | Keyboard-only use, alt text, contrast, screen reader labels. | NFR-05 |
| Compatibility testing | Browsers and screen sizes listed in section 4. | NFR-07 |
| Performance testing | Page load and search response time; load with 1,000 concurrent users. | NFR-01, NFR-06 |
| Security testing | HTTPS, password hashing, session timeout, account lock, basic SQL injection and XSS checks. | NFR-02 |

**Test case classification used in Testworthy**

| Tag | Meaning | Count |
|---|---|---|
| Smoke | Must pass on every build before deeper testing | 10 |
| Regression | Rerun on every release | 29 |
| Negative | Invalid input or failure path | 14 |
| Automation Candidate | Stable, repeatable, high value; first to automate | 16 |

A case can carry more than one tag. Full list: [test-cases.md](test-cases.md).

---

## 6. Entry and Exit Criteria

### 6.1 Entry criteria (testing can start when)
- Requirements FR-01 to FR-15 and NFR-01 to NFR-08 are reviewed and signed off.
- The build is deployed to the QA environment and the release notes are shared.
- The QA environment, test data, payment sandbox and email sandbox are available.
- Test cases are written, reviewed and imported into Testworthy.
- Testers have access to Testworthy and the defect tracker.
- The smoke suite passes on the build.

### 6.2 Exit criteria (testing can stop when)
- 100% of planned test cases are executed, or marked Blocked with a recorded reason.
- All Smoke test cases pass.
- No open Critical defects.
- No more than 2 open Major defects, each with an agreed workaround.
- At least 95% of executed High priority test cases pass.
- The test execution report is shared and accepted by the project lead.

### 6.3 Suspension and resumption
Testing is suspended if the smoke suite fails, if the QA environment is down for more than 4 hours, or if a blocker prevents more than 30% of cases from running. It resumes when a fixed build is deployed and the smoke suite passes again.

---

## 7. Risks and Assumptions

### 7.1 Risks

| # | Risk | Impact | Likelihood | Mitigation |
|---|---|---|---|---|
| R1 | Payment gateway sandbox is slow or unavailable | Checkout tests blocked | Medium | Plan checkout testing early; keep gateway contact; mark Blocked with reason |
| R2 | Email sandbox is unavailable | Registration, reset and confirmation email checks blocked | Medium | Check email first each morning; retest once restored |
| R3 | Duplicate orders or wrong totals reach production | Money loss, customer complaints | Low | Negative and boundary tests on cart and payment; double-click test |
| R4 | Security weakness in login or session | Account takeover, data breach | Medium | Account lock, session timeout, HTTPS and injection checks in S02 and S08 |
| R5 | Performance environment not ready | NFR-01 and NFR-06 not verified before release | High | Run page-load checks with DevTools; escalate the load test |
| R6 | Requirements change late | Rework of test cases | Medium | Traceability matrix kept up to date; review changes with the BA |
| R7 | Limited time and one tester | Lower coverage | Medium | Risk-based priority: High priority cases first |
| R8 | Unstable test data (stock changes after orders) | False failures | Medium | Reset stock before each cycle; use dedicated books per test |

### 7.2 Assumptions
- The application is a web app used in modern browsers without plugins.
- Prices are in USD only and shipping is domestic.
- The payment gateway and email service work as documented; only the integration with them is tested.
- Test data can be reset by the development team when needed.
- Defects will be fixed and redeployed within the planned test window.

---

## 8. Test Deliverables

| Deliverable | When | Location |
|---|---|---|
| High-level test plan (this document) | Before testing | [test-plan.md](test-plan.md), [test-plan.docx](test-plan.docx) |
| Test cases (40 cases in 8 suites) | Before testing | [test-cases.md](test-cases.md) |
| Testworthy import file | Before testing | [testworthy/test-cases-import.csv](testworthy/test-cases-import.csv) |
| Test run and execution results | During testing | Testworthy run R1; [execution/test-execution-results.csv](execution/test-execution-results.csv) |
| Defect reports | During testing | Defect tracker; summary in the execution report |
| Test execution report | End of each cycle | [execution/test-execution-report.md](execution/test-execution-report.md) |
| Test cases and results export from Testworthy (CSV) | End of testing | `testworthy/exports/` (added after running in Testworthy) |

---

## 9. Schedule and Responsibilities

| Activity | Owner | Duration |
|---|---|---|
| Write and review test plan and test cases | QA Intern | 2 days |
| Import cases and set up suites in Testworthy | QA Intern | 0.5 day |
| Smoke test on new build | QA Intern | 0.5 day |
| Cycle 1: full execution | QA Intern | 2 days |
| Defect fixing | Development team | 2 days |
| Cycle 2: retest and regression | QA Intern | 1 day |
| Execution report and sign-off | QA Intern, QA Lead | 0.5 day |

---

## 10. Defect Management

Each defect is logged with ID, title, steps to reproduce, expected and actual result, screenshot, environment, linked test case, severity and priority.

| Severity | Meaning | Example |
|---|---|---|
| Critical | Money, security or data loss; core flow broken with no workaround | Double charge on payment |
| Major | Important function wrong; workaround exists | Quantity above 10 accepted |
| Minor | Small functional issue | Sorting resets on page 2 |
| Trivial | Cosmetic | Misaligned label |

Defect life cycle: New, Open, In Progress, Fixed, Retest, Closed (or Reopened).
