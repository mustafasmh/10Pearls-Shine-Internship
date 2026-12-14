# Online Book Store: Test Cases

Total: **40 test cases** in **8 suites**. Based on the functional and non-functional requirements in [Assignment 1](../online-book-store-requirements/README.md).

**Priority:** High = core flow or data/money at risk; Medium = important but has a workaround; Low = cosmetic or rare.  
**Test type:** Smoke = quick build check of the core flow; Regression = re-run on every release; Negative = invalid input or failure path; Automation Candidate = stable, repetitive, good to automate. A case can carry more than one type.

## Summary by suite

| Suite | Name | Requirements | Cases |
|---|---|---|---|
| S01 | User Registration | FR-01 | 4 |
| S02 | Login and Authentication | FR-02, FR-03, NFR-02 | 6 |
| S03 | Browse Catalog and Book Details | FR-04, FR-06 | 5 |
| S04 | Search Books | FR-05 | 4 |
| S05 | Shopping Cart | FR-07, FR-08, FR-09 | 6 |
| S06 | Checkout and Payment | FR-10, FR-11 | 6 |
| S07 | Order Confirmation, History and Profile | FR-12, FR-13, FR-14 | 4 |
| S08 | Non-Functional (Performance, Security, Usability, Compatibility) | NFR-01 to NFR-08 | 5 |
| | **Total** | | **40** |

## Summary by type

| Type | Cases |
|---|---|
| Smoke | 10 |
| Regression | 29 |
| Negative | 14 |
| Automation Candidate | 16 |

## Summary by priority

| Priority | Cases |
|---|---|
| High | 25 |
| Medium | 14 |
| Low | 1 |

## S01: User Registration

Requirements covered: FR-01

### TC-REG-001: Register a new account with valid details

| Field | Value |
|---|---|
| Test Case ID | TC-REG-001 |
| Test Scenario | Register a new account with valid details |
| Preconditions | User is logged out. Email ali.khan+01@example.com is not registered. |
| Test Steps | 1. Open the homepage and click 'Register'<br>2. Enter Full Name 'Ali Khan'<br>3. Enter Email 'ali.khan+01@example.com'<br>4. Enter Password 'Books2026' and confirm it<br>5. Click 'Create Account' |
| Expected Result | Account is created, user is logged in and redirected to the homepage, header shows 'Hi, Ali', and a welcome email is received. |
| Priority | High |
| Test Type | Smoke; Automation Candidate |
| Requirement | FR-01, US-01 |

### TC-REG-002: Registration is rejected for an email that is already registered

| Field | Value |
|---|---|
| Test Case ID | TC-REG-002 |
| Test Scenario | Registration is rejected for an email that is already registered |
| Preconditions | Account ali.khan@example.com already exists. |
| Test Steps | 1. Open the registration page<br>2. Enter Name 'Ali Khan', Email 'ali.khan@example.com', Password 'Books2026'<br>3. Click 'Create Account' |
| Expected Result | Message 'An account with this email already exists' is shown next to the Email field. No new account is created. |
| Priority | High |
| Test Type | Negative; Regression |
| Requirement | FR-01 |

### TC-REG-003: Registration is rejected for weak passwords

| Field | Value |
|---|---|
| Test Case ID | TC-REG-003 |
| Test Scenario | Registration is rejected for weak passwords |
| Preconditions | User is on the registration page. |
| Test Steps | 1. Enter valid Name and a new Email<br>2. Enter Password 'abc12' (too short) and submit<br>3. Repeat with 'abcdefgh' (no number)<br>4. Repeat with '12345678' (no letter) |
| Expected Result | Each attempt shows 'Password must be at least 8 characters and include a letter and a number'. No account is created. |
| Priority | High |
| Test Type | Negative; Automation Candidate |
| Requirement | FR-01 |

### TC-REG-004: Required field and email format validation on registration

| Field | Value |
|---|---|
| Test Case ID | TC-REG-004 |
| Test Scenario | Required field and email format validation on registration |
| Preconditions | User is on the registration page. |
| Test Steps | 1. Leave all fields empty and click 'Create Account'<br>2. Enter Email 'ali.khan@' and submit<br>3. Enter Email with spaces ' ali@example.com ' and submit |
| Expected Result | Inline errors appear next to each empty required field. Invalid email shows 'Enter a valid email address'. Leading and trailing spaces are trimmed. |
| Priority | Medium |
| Test Type | Negative; Regression |
| Requirement | FR-01, NFR-04 |


## S02: Login and Authentication

Requirements covered: FR-02, FR-03, NFR-02

### TC-LOG-001: Log in with valid credentials

| Field | Value |
|---|---|
| Test Case ID | TC-LOG-001 |
| Test Scenario | Log in with valid credentials |
| Preconditions | Registered user ali.khan@example.com / Books2026 exists. |
| Test Steps | 1. Open the login page<br>2. Enter Email 'ali.khan@example.com'<br>3. Enter Password 'Books2026'<br>4. Click 'Log In' |
| Expected Result | User is redirected to the homepage and the header shows 'Hi, Ali'. |
| Priority | High |
| Test Type | Smoke; Automation Candidate |
| Requirement | FR-02, US-02 |

### TC-LOG-002: Login fails with a wrong password

| Field | Value |
|---|---|
| Test Case ID | TC-LOG-002 |
| Test Scenario | Login fails with a wrong password |
| Preconditions | Registered user ali.khan@example.com exists. |
| Test Steps | 1. Open the login page<br>2. Enter Email 'ali.khan@example.com' and Password 'WrongPass1'<br>3. Click 'Log In' |
| Expected Result | Generic message 'Invalid email or password' is shown. User stays on the login page. |
| Priority | High |
| Test Type | Negative; Automation Candidate |
| Requirement | FR-02 |

### TC-LOG-003: Account locks after 5 consecutive failed logins

| Field | Value |
|---|---|
| Test Case ID | TC-LOG-003 |
| Test Scenario | Account locks after 5 consecutive failed logins |
| Preconditions | Registered user ali.khan@example.com exists and is not locked. |
| Test Steps | 1. Log in with a wrong password 5 times in a row<br>2. Try a 6th time with the correct password<br>3. Wait 15 minutes and log in with the correct password |
| Expected Result | After the 5th failure 'Too many attempts. Try again in 15 minutes' is shown. The correct password is rejected during the lock. Login works after 15 minutes. |
| Priority | High |
| Test Type | Negative; Regression |
| Requirement | FR-02, NFR-02 |

### TC-LOG-004: User can log out

| Field | Value |
|---|---|
| Test Case ID | TC-LOG-004 |
| Test Scenario | User can log out |
| Preconditions | User is logged in. |
| Test Steps | 1. Click the account menu<br>2. Click 'Log Out'<br>3. Press the browser Back button |
| Expected Result | User is logged out and sees the homepage as a guest. Back button does not show account pages. |
| Priority | Medium |
| Test Type | Smoke; Regression |
| Requirement | FR-02 |

### TC-LOG-005: Reset password using the emailed link

| Field | Value |
|---|---|
| Test Case ID | TC-LOG-005 |
| Test Scenario | Reset password using the emailed link |
| Preconditions | Registered user ali.khan@example.com exists. Test mailbox is accessible. |
| Test Steps | 1. Click 'Forgot password?' on the login page<br>2. Enter 'ali.khan@example.com' and submit<br>3. Open the reset email and click the link within 30 minutes<br>4. Set new password 'NewBooks2026'<br>5. Log in with 'NewBooks2026' |
| Expected Result | Reset email is received, new password is saved, and login with the new password succeeds. The old password no longer works. |
| Priority | Medium |
| Test Type | Regression |
| Requirement | FR-03, US-03 |

### TC-LOG-006: Expired or reused reset link is rejected

| Field | Value |
|---|---|
| Test Case ID | TC-LOG-006 |
| Test Scenario | Expired or reused reset link is rejected |
| Preconditions | A reset link older than 30 minutes, and a link that was already used. |
| Test Steps | 1. Open a reset link received 31 minutes ago<br>2. Open a reset link that was already used once |
| Expected Result | Both show 'This link has expired' and do not allow a password change. |
| Priority | Medium |
| Test Type | Negative |
| Requirement | FR-03 |


## S03: Browse Catalog and Book Details

Requirements covered: FR-04, FR-06

### TC-CAT-001: Catalog page lists books with pagination

| Field | Value |
|---|---|
| Test Case ID | TC-CAT-001 |
| Test Scenario | Catalog page lists books with pagination |
| Preconditions | Catalog has more than 20 active books. |
| Test Steps | 1. Open 'All Books' from the homepage<br>2. Count the books on page 1<br>3. Click 'Next' to go to page 2 |
| Expected Result | Page 1 shows 20 books, each with cover, title, author, price and stock status. Page 2 shows the next set with no repeats. |
| Priority | High |
| Test Type | Smoke; Automation Candidate |
| Requirement | FR-04, US-04 |

### TC-CAT-002: Filter by category and sort by price

| Field | Value |
|---|---|
| Test Case ID | TC-CAT-002 |
| Test Scenario | Filter by category and sort by price |
| Preconditions | Catalog has books in 'Science Fiction'. |
| Test Steps | 1. Open the catalog<br>2. Select category 'Science Fiction'<br>3. Select sort 'Price: Low to High' |
| Expected Result | Only Science Fiction books are shown, ordered from lowest to highest price. |
| Priority | High |
| Test Type | Regression; Automation Candidate |
| Requirement | FR-04 |

### TC-CAT-003: View details of an in-stock book

| Field | Value |
|---|---|
| Test Case ID | TC-CAT-003 |
| Test Scenario | View details of an in-stock book |
| Preconditions | 'The Alchemist' is in stock. |
| Test Steps | 1. Search for 'The Alchemist'<br>2. Click the book in the results |
| Expected Result | Details page shows cover, title, author, price, format, description, publisher, publication date, ISBN, page count, stock status and average rating. 'Add to Cart' is enabled. |
| Priority | High |
| Test Type | Smoke; Regression |
| Requirement | FR-06, US-06 |

### TC-CAT-004: Out-of-stock book cannot be added to cart

| Field | Value |
|---|---|
| Test Case ID | TC-CAT-004 |
| Test Scenario | Out-of-stock book cannot be added to cart |
| Preconditions | 'Dune' has 0 copies in stock. |
| Test Steps | 1. Open the details page for 'Dune' |
| Expected Result | Stock status shows 'Out of Stock' and the 'Add to Cart' button is disabled. |
| Priority | High |
| Test Type | Negative; Regression |
| Requirement | FR-06, FR-07 |

### TC-CAT-005: Deactivated book is hidden from customers

| Field | Value |
|---|---|
| Test Case ID | TC-CAT-005 |
| Test Scenario | Deactivated book is hidden from customers |
| Preconditions | Admin has deactivated the book 'Old Atlas 1999'. |
| Test Steps | 1. Browse the catalog as a customer<br>2. Search for 'Old Atlas 1999'<br>3. Open its old details URL directly |
| Expected Result | The book does not appear in the catalog or search, and the direct URL shows 'Book not available'. |
| Priority | Low |
| Test Type | Regression |
| Requirement | FR-15 |


## S04: Search Books

Requirements covered: FR-05

### TC-SRC-001: Search by book title

| Field | Value |
|---|---|
| Test Case ID | TC-SRC-001 |
| Test Scenario | Search by book title |
| Preconditions | 'The Alchemist' exists in the catalog. |
| Test Steps | 1. Type 'The Alchemist' in the search bar<br>2. Press Enter |
| Expected Result | Results include 'The Alchemist'. Each result shows cover, title, author and price, and the result count is shown. |
| Priority | High |
| Test Type | Smoke; Automation Candidate |
| Requirement | FR-05, US-05 |

### TC-SRC-002: Search by author, ISBN and partial, mixed-case text

| Field | Value |
|---|---|
| Test Case ID | TC-SRC-002 |
| Test Scenario | Search by author, ISBN and partial, mixed-case text |
| Preconditions | Books by 'Paulo Coelho' exist; ISBN 9780062315007 exists. |
| Test Steps | 1. Search 'Paulo Coelho'<br>2. Search 'paulo coel'<br>3. Search '9780062315007' |
| Expected Result | Author search returns only Paulo Coelho books. Partial, lower-case text returns the same results. ISBN search returns exactly 'The Alchemist'. |
| Priority | High |
| Test Type | Regression; Automation Candidate |
| Requirement | FR-05 |

### TC-SRC-003: Search with no matching results

| Field | Value |
|---|---|
| Test Case ID | TC-SRC-003 |
| Test Scenario | Search with no matching results |
| Preconditions | None. |
| Test Steps | 1. Search 'xyzqwe123' |
| Expected Result | Message 'No books found' is shown with suggestions to browse popular categories. |
| Priority | Medium |
| Test Type | Negative; Regression |
| Requirement | FR-05 |

### TC-SRC-004: Search handles special characters and script input safely

| Field | Value |
|---|---|
| Test Case ID | TC-SRC-004 |
| Test Scenario | Search handles special characters and script input safely |
| Preconditions | None. |
| Test Steps | 1. Search "<script>alert(1)</script>"<br>2. Search "' OR 1=1 --" |
| Expected Result | Input is shown as plain text. No script runs, no database error appears, and 'No books found' is displayed. |
| Priority | High |
| Test Type | Negative; Regression |
| Requirement | FR-05, NFR-02 |


## S05: Shopping Cart

Requirements covered: FR-07, FR-08, FR-09

### TC-CRT-001: Add a book to the cart

| Field | Value |
|---|---|
| Test Case ID | TC-CRT-001 |
| Test Scenario | Add a book to the cart |
| Preconditions | Cart is empty. 'The Alchemist' costs $12.00 and is in stock. |
| Test Steps | 1. Open the details page for 'The Alchemist'<br>2. Click 'Add to Cart'<br>3. Open the cart |
| Expected Result | Cart badge shows 1. Cart contains 'The Alchemist', quantity 1, subtotal $12.00. |
| Priority | High |
| Test Type | Smoke; Automation Candidate |
| Requirement | FR-07, US-07 |

### TC-CRT-002: Adding the same book again increases its quantity

| Field | Value |
|---|---|
| Test Case ID | TC-CRT-002 |
| Test Scenario | Adding the same book again increases its quantity |
| Preconditions | Cart has 'The Alchemist' x1. |
| Test Steps | 1. Add 'The Alchemist' to the cart again<br>2. Open the cart |
| Expected Result | Cart shows one line for 'The Alchemist' with quantity 2 and subtotal $24.00. Badge shows 2. |
| Priority | High |
| Test Type | Regression; Automation Candidate |
| Requirement | FR-07 |

### TC-CRT-003: Update item quantity recalculates totals

| Field | Value |
|---|---|
| Test Case ID | TC-CRT-003 |
| Test Scenario | Update item quantity recalculates totals |
| Preconditions | Cart has 'The Alchemist' x1 at $12.00. |
| Test Steps | 1. Open the cart<br>2. Change the quantity to 3 |
| Expected Result | Subtotal becomes $36.00, and tax and total recalculate immediately without a page reload. |
| Priority | High |
| Test Type | Regression; Automation Candidate |
| Requirement | FR-08, US-08 |

### TC-CRT-004: Remove an item and set quantity to 0

| Field | Value |
|---|---|
| Test Case ID | TC-CRT-004 |
| Test Scenario | Remove an item and set quantity to 0 |
| Preconditions | Cart has 'The Alchemist' and 'Sapiens'. |
| Test Steps | 1. Click 'Remove' on 'Sapiens'<br>2. Set the quantity of 'The Alchemist' to 0 |
| Expected Result | 'Sapiens' is removed and totals recalculate. Setting quantity to 0 removes 'The Alchemist', and the cart shows 'Your cart is empty'. |
| Priority | Medium |
| Test Type | Regression |
| Requirement | FR-08 |

### TC-CRT-005: Quantity outside 1 to 10 is not accepted

| Field | Value |
|---|---|
| Test Case ID | TC-CRT-005 |
| Test Scenario | Quantity outside 1 to 10 is not accepted |
| Preconditions | Cart has 'The Alchemist' x1. |
| Test Steps | 1. Enter quantity 11<br>2. Enter quantity -1<br>3. Enter quantity 'abc' |
| Expected Result | Values above 10, negative and non-numeric are rejected with 'Quantity must be between 1 and 10'. Quantity stays at the last valid value. |
| Priority | Medium |
| Test Type | Negative; Automation Candidate |
| Requirement | FR-07, FR-08 |

### TC-CRT-006: Guest cart is merged into the account cart on login

| Field | Value |
|---|---|
| Test Case ID | TC-CRT-006 |
| Test Scenario | Guest cart is merged into the account cart on login |
| Preconditions | Account cart already has 'Sapiens'. User is logged out. |
| Test Steps | 1. As a guest, add 'The Alchemist' to the cart<br>2. Log in with the account<br>3. Open the cart |
| Expected Result | Cart contains both 'Sapiens' and 'The Alchemist'. Nothing is lost. |
| Priority | Medium |
| Test Type | Regression |
| Requirement | FR-09, US-09 |


## S06: Checkout and Payment

Requirements covered: FR-10, FR-11

### TC-CHK-001: Guest is asked to log in before checkout

| Field | Value |
|---|---|
| Test Case ID | TC-CHK-001 |
| Test Scenario | Guest is asked to log in before checkout |
| Preconditions | Guest has 'The Alchemist' in the cart. |
| Test Steps | 1. Open the cart<br>2. Click 'Proceed to Checkout'<br>3. Log in with valid credentials |
| Expected Result | Guest is redirected to the login page. After login the user returns to checkout and the cart still contains 'The Alchemist'. |
| Priority | High |
| Test Type | Smoke; Regression |
| Requirement | FR-09, FR-10 |

### TC-CHK-002: Complete checkout with a valid card (end-to-end)

| Field | Value |
|---|---|
| Test Case ID | TC-CHK-002 |
| Test Scenario | Complete checkout with a valid card (end-to-end) |
| Preconditions | Logged-in customer with 'The Alchemist' in the cart. Gateway sandbox test card 4242 4242 4242 4242. |
| Test Steps | 1. Click 'Proceed to Checkout'<br>2. Enter a valid shipping address<br>3. Select 'Standard Shipping'<br>4. Review the order summary<br>5. Enter test card 4242 4242 4242 4242, any future expiry, CVC 123<br>6. Click 'Pay Now' |
| Expected Result | Payment is approved, an order is created, and the confirmation page is shown. Checkout takes no more than 4 steps. |
| Priority | High |
| Test Type | Smoke; Automation Candidate |
| Requirement | FR-10, FR-11, US-10 |

### TC-CHK-003: Payment declined by the bank

| Field | Value |
|---|---|
| Test Case ID | TC-CHK-003 |
| Test Scenario | Payment declined by the bank |
| Preconditions | Logged-in customer on the payment step. Sandbox decline card 4000 0000 0000 0002. |
| Test Steps | 1. Enter the decline test card<br>2. Click 'Pay Now' |
| Expected Result | Message 'Payment declined. Please use another card' is shown. No order is created and the cart is unchanged. |
| Priority | High |
| Test Type | Negative; Automation Candidate |
| Requirement | FR-11 |

### TC-CHK-004: Checkout blocked when requested quantity exceeds stock

| Field | Value |
|---|---|
| Test Case ID | TC-CHK-004 |
| Test Scenario | Checkout blocked when requested quantity exceeds stock |
| Preconditions | Customer has 2 copies of 'Dune' in the cart; only 1 copy left in stock. |
| Test Steps | 1. Proceed to checkout<br>2. Complete shipping details<br>3. Click 'Place Order' |
| Expected Result | Message 'Only 1 copy of Dune is available' is shown and the payment is not processed. |
| Priority | High |
| Test Type | Negative; Regression |
| Requirement | FR-10, NFR-08 |

### TC-CHK-005: Shipping address required fields are validated

| Field | Value |
|---|---|
| Test Case ID | TC-CHK-005 |
| Test Scenario | Shipping address required fields are validated |
| Preconditions | Logged-in customer on the shipping step. |
| Test Steps | 1. Leave Address Line 1, City and Postal Code empty<br>2. Click 'Continue' |
| Expected Result | Inline errors show next to each missing field and the user cannot continue. |
| Priority | Medium |
| Test Type | Negative; Regression |
| Requirement | FR-10, NFR-04 |

### TC-CHK-006: Double-clicking 'Pay Now' does not charge twice

| Field | Value |
|---|---|
| Test Case ID | TC-CHK-006 |
| Test Scenario | Double-clicking 'Pay Now' does not charge twice |
| Preconditions | Logged-in customer on the payment step with a valid card. |
| Test Steps | 1. Double-click 'Pay Now' quickly<br>2. Check order history and gateway sandbox transactions |
| Expected Result | Exactly one order and one charge are created. The button is disabled after the first click. |
| Priority | High |
| Test Type | Negative; Regression |
| Requirement | FR-11, NFR-08 |


## S07: Order Confirmation, History and Profile

Requirements covered: FR-12, FR-13, FR-14

### TC-ORD-001: Order confirmation page shows correct details

| Field | Value |
|---|---|
| Test Case ID | TC-ORD-001 |
| Test Scenario | Order confirmation page shows correct details |
| Preconditions | Customer has just paid successfully (TC-CHK-002). |
| Test Steps | 1. Review the confirmation page<br>2. Open the cart |
| Expected Result | Page shows a unique order number, items, total and estimated delivery date. Cart is empty and stock for the book is reduced by the ordered quantity. |
| Priority | High |
| Test Type | Smoke; Regression |
| Requirement | FR-12, US-11 |

### TC-ORD-002: Order confirmation email is sent within 5 minutes

| Field | Value |
|---|---|
| Test Case ID | TC-ORD-002 |
| Test Scenario | Order confirmation email is sent within 5 minutes |
| Preconditions | Customer has just placed an order. Test mailbox is accessible. |
| Test Steps | 1. Place an order<br>2. Check the customer mailbox for 5 minutes |
| Expected Result | A confirmation email with the order number, items and total arrives within 5 minutes. |
| Priority | High |
| Test Type | Regression |
| Requirement | FR-12 |

### TC-ORD-003: View order history

| Field | Value |
|---|---|
| Test Case ID | TC-ORD-003 |
| Test Scenario | View order history |
| Preconditions | Logged-in customer has placed 2 orders. |
| Test Steps | 1. Open the account menu<br>2. Click 'My Orders' |
| Expected Result | Both orders are listed with order number, date, items, total and status, newest first. |
| Priority | Medium |
| Test Type | Regression; Automation Candidate |
| Requirement | FR-13, US-12 |

### TC-ORD-004: Update profile and change password

| Field | Value |
|---|---|
| Test Case ID | TC-ORD-004 |
| Test Scenario | Update profile and change password |
| Preconditions | Logged-in customer. |
| Test Steps | 1. Open 'My Profile' and change phone number; save<br>2. Add a new shipping address; save<br>3. Change password: enter a wrong current password<br>4. Change password with the correct current password |
| Expected Result | Phone and address are saved. Wrong current password is rejected. With the correct current password the change succeeds. |
| Priority | Medium |
| Test Type | Regression |
| Requirement | FR-14, US-13 |


## S08: Non-Functional (Performance, Security, Usability, Compatibility)

Requirements covered: NFR-01 to NFR-08

### TC-NFR-001: Key pages load within 3 seconds

| Field | Value |
|---|---|
| Test Case ID | TC-NFR-001 |
| Test Scenario | Key pages load within 3 seconds |
| Preconditions | QA environment, 10 Mbps throttled connection in Chrome DevTools. |
| Test Steps | 1. Load the homepage, catalog page and a book details page<br>2. Record load time for each from the Network tab |
| Expected Result | Each page loads in 3 seconds or less. |
| Priority | Medium |
| Test Type | Regression |
| Requirement | NFR-01 |

### TC-NFR-002: Session expires after 30 minutes of inactivity

| Field | Value |
|---|---|
| Test Case ID | TC-NFR-002 |
| Test Scenario | Session expires after 30 minutes of inactivity |
| Preconditions | Customer is logged in. |
| Test Steps | 1. Stay inactive for 30 minutes<br>2. Click 'My Orders' |
| Expected Result | User is redirected to the login page with 'Your session has expired'. |
| Priority | High |
| Test Type | Regression; Automation Candidate |
| Requirement | NFR-02 |

### TC-NFR-003: HTTPS is enforced and passwords are not exposed

| Field | Value |
|---|---|
| Test Case ID | TC-NFR-003 |
| Test Scenario | HTTPS is enforced and passwords are not exposed |
| Preconditions | None. |
| Test Steps | 1. Open the site using http://<br>2. Inspect the login request in DevTools<br>3. Ask the developer to confirm password storage in the test database |
| Expected Result | HTTP redirects to HTTPS (TLS 1.2+). Password is sent only over HTTPS and stored as a bcrypt or Argon2 hash, never plain text. |
| Priority | High |
| Test Type | Regression |
| Requirement | NFR-02 |

### TC-NFR-004: Checkout can be completed with the keyboard only

| Field | Value |
|---|---|
| Test Case ID | TC-NFR-004 |
| Test Scenario | Checkout can be completed with the keyboard only |
| Preconditions | Customer has a book in the cart. |
| Test Steps | 1. Use only Tab, Shift+Tab, Enter and Space to go from cart to order confirmation |
| Expected Result | Every field and button is reachable and shows a visible focus outline. The order is placed. |
| Priority | Medium |
| Test Type | Regression |
| Requirement | NFR-05, US-15 |

### TC-NFR-005: System handles 1,000 concurrent users

| Field | Value |
|---|---|
| Test Case ID | TC-NFR-005 |
| Test Scenario | System handles 1,000 concurrent users |
| Preconditions | Load testing tool (JMeter) and a performance environment. |
| Test Steps | 1. Run a JMeter test ramping to 1,000 users browsing and searching<br>2. Record response times and error rate |
| Expected Result | 95% of search requests return in 2 seconds or less with an error rate under 1%. |
| Priority | Medium |
| Test Type | Regression |
| Requirement | NFR-06, NFR-01 |

## Traceability: requirement to test cases

| Requirement | Test cases |
|---|---|
| FR-01 | TC-REG-001, TC-REG-002, TC-REG-003, TC-REG-004 |
| FR-02 | TC-LOG-001, TC-LOG-002, TC-LOG-003, TC-LOG-004 |
| FR-03 | TC-LOG-005, TC-LOG-006 |
| FR-04 | TC-CAT-001, TC-CAT-002 |
| FR-05 | TC-SRC-001, TC-SRC-002, TC-SRC-003, TC-SRC-004 |
| FR-06 | TC-CAT-003, TC-CAT-004 |
| FR-07 | TC-CAT-004, TC-CRT-001, TC-CRT-002, TC-CRT-005 |
| FR-08 | TC-CRT-003, TC-CRT-004, TC-CRT-005 |
| FR-09 | TC-CRT-006, TC-CHK-001 |
| FR-10 | TC-CHK-001, TC-CHK-002, TC-CHK-004, TC-CHK-005 |
| FR-11 | TC-CHK-002, TC-CHK-003, TC-CHK-006 |
| FR-12 | TC-ORD-001, TC-ORD-002 |
| FR-13 | TC-ORD-003 |
| FR-14 | TC-ORD-004 |
| FR-15 | TC-CAT-005 |
| NFR-01 | TC-NFR-001, TC-NFR-005 |
| NFR-02 | TC-LOG-003, TC-SRC-004, TC-NFR-002, TC-NFR-003 |
| NFR-04 | TC-REG-004, TC-CHK-005 |
| NFR-05 | TC-NFR-004 |
| NFR-06 | TC-NFR-005 |
| NFR-08 | TC-CHK-004, TC-CHK-006 |
