# Online Book Store: Requirement Analysis Document

| Field | Value |
|---|---|
| Project | Online Book Store (e-commerce web application) |
| Document type | Requirement Analysis (Manual QA) |
| Version | 1.0 |
| Prepared by | Sayed Mustafa Hussain, QA Intern |
| Date | 14 December 2026 |
| Status | Submitted for review |

---

## Table of Contents

1. [Introduction](#1-introduction)
2. [Requirement Understanding](#2-requirement-understanding)
3. [Functional Requirements](#3-functional-requirements)
4. [Non-Functional Requirements](#4-non-functional-requirements)
5. [User Stories](#5-user-stories)
6. [Acceptance Criteria (Gherkin)](#6-acceptance-criteria-gherkin)
7. [Traceability Matrix](#7-traceability-matrix)
8. [Assumptions, Constraints and Out of Scope](#8-assumptions-constraints-and-out-of-scope)
9. [Glossary](#9-glossary)

---

## 1. Introduction

### 1.1 Purpose
This document analyzes the business needs of an Online Book Store and translates them into structured, testable requirements: functional requirements, non-functional requirements, user stories and acceptance criteria written in Gherkin. It is intended to serve as the basis for manual test design and execution.

### 1.2 Business Goal
Provide customers with a simple, fast and secure way to discover, select and buy books online, while giving the store a reliable channel to sell its catalog and manage orders.

### 1.3 Scope
In scope: catalog browsing, search, book details, shopping cart, checkout and payment, order confirmation and history, and user account management (registration, login, profile, password reset).

### 1.4 Stakeholders and User Roles

| Role | Description |
|---|---|
| Guest (Visitor) | Unregistered user who can browse, search, view details and use a cart. Must log in or register to check out. |
| Registered Customer | Logged-in user who can purchase books, view orders and manage their account. |
| Administrator | Store staff who manage the catalog, stock and orders (covered only where it affects customer flows). |
| Payment Gateway | External system that authorizes card payments. |
| Email Service | External system that sends confirmation and password reset emails. |

---

## 2. Requirement Understanding

### 2.1 User Expectations
From the perspective of a person buying books online, the platform is expected to:

- **Be easy to explore.** Users expect a clear catalog organized by category, with covers, titles, authors and prices visible at a glance.
- **Find books quickly.** Users expect a search box that matches title, author, category and ISBN, tolerates partial input, and returns relevant results in about a second.
- **Give enough information to decide.** A book page should show the cover, title, author, price, format, description, publisher, ISBN, page count, stock status and ratings.
- **Make buying simple.** Adding to cart should take one click, the cart should update totals instantly, and checkout should take no more than a few steps.
- **Be trustworthy.** Payment must be secure, prices must be accurate, and the user must receive a clear confirmation on screen and by email.
- **Remember the user.** Cart contents, addresses and order history should be available after logging in again.
- **Work everywhere.** The site should work on desktop and mobile browsers and be usable with a keyboard and screen reader.

### 2.2 Expected System Behavior

| Capability | Expected behavior |
|---|---|
| Browse books | Catalog lists books with pagination, category filters and sorting (price, title, newest, rating). |
| Search books | Keyword search over title, author, category and ISBN; shows a "no results" message with suggestions when nothing matches. |
| View book details | Dedicated page per book with full metadata and an "Add to Cart" action (disabled when out of stock). |
| Add books to cart | Adds the selected quantity, merges duplicates, recalculates subtotal, shows a cart count badge. |
| Purchase books online | Checkout collects shipping address, shipping method and payment, then places the order after successful payment. |
| Manage user accounts | Register, log in, log out, reset password, edit profile and addresses, view order history. |

### 2.3 Key Workflows

**WF-01: Browse and discover**
1. User opens the homepage.
2. User selects a category or opens the full catalog.
3. System shows a paginated list of books.
4. User filters or sorts the list.
5. User clicks a book to open its details page.

**WF-02: Search for a book**
1. User types a keyword (title, author, category or ISBN) in the search bar.
2. System suggests matches as the user types (after 3 characters).
3. User submits the search.
4. System displays matching results with the result count, or a "no results" message.

**WF-03: Add to cart and manage cart**
1. User clicks "Add to Cart" on a listing or details page.
2. System adds the item and updates the cart badge.
3. User opens the cart, changes quantities or removes items.
4. System recalculates subtotal, tax and total.

**WF-04: Checkout and payment**
1. User clicks "Proceed to Checkout".
2. System asks a guest to log in or register; a logged-in user continues.
3. User enters or selects a shipping address and shipping method.
4. User enters payment details.
5. System validates stock and sends the payment to the gateway.
6. On success, the system creates the order, reduces stock, empties the cart and shows the confirmation page.
7. System emails the order confirmation.
8. On failure, the system shows the reason and keeps the cart intact.

**WF-05: Account management**
1. User registers with name, email and password, or logs in.
2. User edits profile details and saved addresses.
3. User views order history and order status.
4. User resets a forgotten password through an emailed link.

```mermaid
flowchart LR
    A[Homepage] --> B[Browse / Search]
    B --> C[Book Details]
    C --> D[Add to Cart]
    D --> E[Cart]
    E --> F{Logged in?}
    F -- No --> G[Login / Register]
    G --> H[Checkout]
    F -- Yes --> H
    H --> I[Payment]
    I -- Success --> J[Order Confirmation + Email]
    I -- Failure --> K[Error, cart kept]
    K --> H
```

---

## 3. Functional Requirements

Priority uses MoSCoW: **M** = Must have, **S** = Should have, **C** = Could have.

| ID | Requirement | Description | Priority |
|---|---|---|---|
| FR-01 | User registration | The system shall allow a visitor to create an account with full name, unique email and password. Passwords must be at least 8 characters with at least one letter and one number. Duplicate emails are rejected with a clear message. | M |
| FR-02 | User login and logout | The system shall authenticate a registered user by email and password, start a session, and allow the user to log out. Invalid credentials show a generic error ("Invalid email or password"). After 5 consecutive failed attempts the account is locked for 15 minutes. | M |
| FR-03 | Password reset | The system shall let a user request a password reset link by email. The link is single use and expires after 30 minutes. | S |
| FR-04 | Browse book catalog | The system shall display books in a paginated list (20 per page) showing cover, title, author, price and stock status, with filtering by category and sorting by price, title, newest and rating. | M |
| FR-05 | Search books | The system shall let users search by title, author, category or ISBN. Search is case-insensitive and supports partial matches. If nothing matches, the system shows "No books found" with suggestions. | M |
| FR-06 | View book details | The system shall show a details page with cover, title, author, price, format, description, publisher, publication date, ISBN, page count, stock status and average rating. | M |
| FR-07 | Add books to cart | The system shall let users add an in-stock book to the cart with a quantity from 1 to 10. Adding the same book again increases its quantity. The cart badge updates immediately. Out-of-stock books cannot be added. | M |
| FR-08 | Update and remove cart items | The system shall let users change the quantity of a cart item or remove it. Subtotal, tax and total recalculate immediately. Setting the quantity to 0 removes the item. | M |
| FR-09 | Cart persistence | The system shall keep a guest cart for the browser session and save a logged-in user's cart to their account. A guest cart is merged into the account cart on login. | S |
| FR-10 | Checkout | The system shall require login to check out, collect a shipping address and shipping method, re-validate stock and prices, and show an order summary before payment. | M |
| FR-11 | Payment processing | The system shall accept credit and debit card payments through a PCI DSS compliant payment gateway. Declined payments show the reason and keep the cart. An order is created only after successful payment. | M |
| FR-12 | Order confirmation | After successful payment the system shall show a confirmation page with a unique order number, items, total and estimated delivery date, and send a confirmation email within 5 minutes. Stock is reduced and the cart is emptied. | M |
| FR-13 | Order history | The system shall let a logged-in user view past orders with order number, date, items, total and status (Placed, Shipped, Delivered, Cancelled). | S |
| FR-14 | Manage profile | The system shall let a logged-in user update name, phone number, password and saved shipping addresses. Changing the password requires the current password. | S |
| FR-15 | Catalog management (Admin) | The system shall let an administrator add, edit and deactivate books and update stock quantity. Deactivated books are not shown to customers. | C |

---

## 4. Non-Functional Requirements

| ID | Category | Requirement | Measurable target | How to verify |
|---|---|---|---|---|
| NFR-01 | Performance | Pages and search must respond quickly. | Homepage, catalog and book details load in ≤ 3 s on a 10 Mbps connection; search results return in ≤ 2 s for 95% of requests. | Load testing tool (e.g. JMeter), browser DevTools / Lighthouse |
| NFR-02 | Security | User data and payments must be protected. | All traffic over HTTPS (TLS 1.2+); passwords stored with a salted hash (bcrypt or Argon2), never in plain text; card data never stored by the store (handled by PCI DSS gateway); sessions expire after 30 minutes of inactivity; inputs protected against SQL injection and XSS (OWASP Top 10). | Security scan (e.g. OWASP ZAP), database inspection, session timeout test |
| NFR-03 | Availability | The store must be available for shopping. | 99.9% monthly uptime (about 43 minutes of downtime per month), excluding announced maintenance windows outside 00:00 to 04:00 local time. | Uptime monitoring reports |
| NFR-04 | Usability | The site must be easy to use for first-time buyers. | A new user can find a book and complete checkout in ≤ 5 minutes and ≤ 4 checkout steps; every form error is shown next to the field in plain language. | Usability test with 5 users, checkout step count |
| NFR-05 | Accessibility | The site must be usable by people with disabilities. | Conforms to WCAG 2.1 Level AA: all images have alt text, all functions work with keyboard only, colour contrast ≥ 4.5:1 for text. | Lighthouse / axe audit, keyboard-only walkthrough, screen reader check |
| NFR-06 | Scalability | The system must handle growth and peak sales. | Supports 1,000 concurrent users and 100 orders per minute with response times within NFR-01; catalog of 100,000+ titles without search slowing beyond NFR-01. | Load and stress testing |
| NFR-07 | Compatibility | The site must work across devices and browsers. | Works on the latest two versions of Chrome, Firefox, Safari and Edge; responsive layout from 360 px to 1920 px width. | Cross-browser and responsive testing |
| NFR-08 | Reliability / Data integrity | Orders and payments must never be lost or duplicated. | Zero duplicate charges for a single order; stock never goes below 0; daily backups with recovery in ≤ 4 hours. | Concurrency test on last item in stock, double-click "Pay" test, backup restore drill |

---

## 5. User Stories

Format: **As a** *role*, **I want** *goal*, **so that** *benefit*.

| ID | User Story | Linked FR | Priority |
|---|---|---|---|
| US-01 | As a **visitor**, I want to register with my email and password, so that I can buy books and track my orders. | FR-01 | M |
| US-02 | As a **registered customer**, I want to log in securely, so that I can access my cart, orders and saved details. | FR-02 | M |
| US-03 | As a **registered customer**, I want to reset my password if I forget it, so that I can regain access to my account. | FR-03 | S |
| US-04 | As a **visitor**, I want to browse books by category and sort them by price, so that I can discover books that fit my interest and budget. | FR-04 | M |
| US-05 | As a **visitor**, I want to search books by title, author or category, so that I can quickly find the book I am looking for. | FR-05 | M |
| US-06 | As a **visitor**, I want to see full details of a book, so that I can decide whether to buy it. | FR-06 | M |
| US-07 | As a **shopper**, I want to add books to my cart, so that I can buy several books in one order. | FR-07 | M |
| US-08 | As a **shopper**, I want to change quantities or remove books from my cart, so that I only pay for what I actually want. | FR-08 | M |
| US-09 | As a **registered customer**, I want my cart to be saved when I log out, so that I can finish my purchase later or on another device. | FR-09 | S |
| US-10 | As a **registered customer**, I want to enter my shipping address and pay by card, so that I can receive my books at home. | FR-10, FR-11 | M |
| US-11 | As a **registered customer**, I want to receive an order confirmation on screen and by email, so that I know my purchase succeeded and have a record of it. | FR-12 | M |
| US-12 | As a **registered customer**, I want to see my past orders and their status, so that I can track deliveries. | FR-13 | S |
| US-13 | As a **registered customer**, I want to update my profile and addresses, so that my orders are delivered to the right place. | FR-14 | S |
| US-14 | As an **administrator**, I want to add books and update stock, so that customers only see accurate, available products. | FR-15 | C |
| US-15 | As a **customer using a screen reader**, I want every page to be accessible by keyboard and screen reader, so that I can shop independently. | NFR-05 | M |

---

## 6. Acceptance Criteria (Gherkin)

The scenarios below are also provided as executable-style `.feature` files in the [`features/`](features/) folder.

### Feature: User Registration (US-01, FR-01)

```gherkin
Scenario: Successful registration with valid details
  Given the visitor is on the registration page
  When the visitor enters name "Ali Khan", email "ali.khan@example.com" and password "Books2026"
  And the visitor submits the registration form
  Then the account should be created
  And the visitor should be logged in and redirected to the homepage
  And a welcome email should be sent to "ali.khan@example.com"

Scenario: Registration with an already registered email
  Given an account already exists for "ali.khan@example.com"
  And the visitor is on the registration page
  When the visitor registers with email "ali.khan@example.com"
  Then the system should show the message "An account with this email already exists"
  And no new account should be created

Scenario Outline: Registration rejected for a weak password
  Given the visitor is on the registration page
  When the visitor registers with password "<password>"
  Then the system should show the message "Password must be at least 8 characters and include a letter and a number"

  Examples:
    | password |
    | abc12    |
    | abcdefgh |
    | 12345678 |
```

### Feature: User Login (US-02, FR-02)

```gherkin
Scenario: Successful login with valid credentials
  Given a registered user with email "ali.khan@example.com" and password "Books2026"
  And the user is on the login page
  When the user logs in with email "ali.khan@example.com" and password "Books2026"
  Then the user should be redirected to the homepage
  And the header should show "Hi, Ali"

Scenario: Login fails with a wrong password
  Given a registered user with email "ali.khan@example.com"
  When the user logs in with password "WrongPass1"
  Then the system should show the message "Invalid email or password"
  And the user should remain on the login page

Scenario: Account locks after 5 failed attempts
  Given a registered user with email "ali.khan@example.com"
  When the user enters a wrong password 5 times in a row
  Then the account should be locked for 15 minutes
  And the system should show the message "Too many attempts. Try again in 15 minutes"
```

### Feature: Browse Catalog (US-04, FR-04)

```gherkin
Scenario: Filter books by category and sort by price
  Given the user is on the catalog page
  When the user selects the category "Science Fiction"
  And the user sorts by "Price: Low to High"
  Then only "Science Fiction" books should be displayed
  And the books should be ordered from lowest to highest price
```

### Feature: Search Books (US-05, FR-05)

```gherkin
Scenario: Search for a book by title
  Given the user is on the bookstore homepage
  When the user searches for "The Alchemist"
  Then the system should display search results containing "The Alchemist"
  And each result should show the cover, title, author and price

Scenario: Search for books by author
  Given the user is on the bookstore homepage
  When the user searches for "Paulo Coelho"
  Then every displayed result should have "Paulo Coelho" as the author

Scenario: Search with no matching results
  Given the user is on the bookstore homepage
  When the user searches for "xyzqwe123"
  Then the system should show the message "No books found"
  And the system should suggest browsing popular categories
```

### Feature: Book Details (US-06, FR-06)

```gherkin
Scenario: View details of an in-stock book
  Given the user is on the search results page for "The Alchemist"
  When the user clicks on the book "The Alchemist"
  Then the book details page should display the title, author, price, description, ISBN, publisher and stock status
  And the "Add to Cart" button should be enabled

Scenario: Out-of-stock book cannot be added to cart
  Given the book "Dune" has 0 copies in stock
  When the user opens the details page for "Dune"
  Then the stock status should show "Out of Stock"
  And the "Add to Cart" button should be disabled
```

### Feature: Shopping Cart (US-07, US-08, FR-07, FR-08)

```gherkin
Scenario: Add a book to the cart
  Given the user is on the details page for "The Alchemist" priced at $12.00
  When the user clicks "Add to Cart"
  Then the cart badge should show 1
  And the cart should contain "The Alchemist" with quantity 1 and subtotal $12.00

Scenario: Adding the same book again increases quantity
  Given the cart contains "The Alchemist" with quantity 1
  When the user adds "The Alchemist" to the cart again
  Then the cart should contain "The Alchemist" with quantity 2
  And the cart should not contain a duplicate line for "The Alchemist"

Scenario: Update quantity in the cart
  Given the cart contains "The Alchemist" with quantity 1 priced at $12.00
  When the user changes the quantity to 3
  Then the subtotal should be updated to $36.00

Scenario: Remove a book from the cart
  Given the cart contains "The Alchemist" and "Dune"
  When the user removes "Dune" from the cart
  Then the cart should contain only "The Alchemist"
  And the cart total should be recalculated
```

### Feature: Checkout and Payment (US-10, FR-10, FR-11)

```gherkin
Scenario: Guest is asked to log in before checkout
  Given a guest user has "The Alchemist" in the cart
  When the guest clicks "Proceed to Checkout"
  Then the system should redirect the guest to the login page
  And after logging in the cart should still contain "The Alchemist"

Scenario: Successful checkout with a valid card
  Given a logged-in customer has "The Alchemist" in the cart
  And the customer is on the checkout page
  When the customer enters a valid shipping address
  And selects "Standard Shipping"
  And pays with a valid card
  Then the payment should be approved
  And the order should be created
  And the customer should see the order confirmation page

Scenario: Payment declined
  Given a logged-in customer is on the payment step
  When the customer pays with a card that is declined by the bank
  Then the system should show the message "Payment declined. Please use another card"
  And no order should be created
  And the cart should remain unchanged

Scenario: Checkout blocked when stock runs out
  Given a logged-in customer has 2 copies of "Dune" in the cart
  And only 1 copy of "Dune" is left in stock
  When the customer places the order
  Then the system should show the message "Only 1 copy of Dune is available"
  And the payment should not be processed
```

### Feature: Order Confirmation and History (US-11, US-12, FR-12, FR-13)

```gherkin
Scenario: Order confirmation is shown and emailed
  Given a customer has completed payment successfully
  Then the confirmation page should show a unique order number, the items, the total and the estimated delivery date
  And a confirmation email should be sent to the customer within 5 minutes
  And the cart should be empty

Scenario: View order history
  Given a logged-in customer has placed 2 orders
  When the customer opens "My Orders"
  Then the system should list 2 orders with order number, date, total and status
```

### Feature: Password Reset (US-03, FR-03)

```gherkin
Scenario: Reset password using an emailed link
  Given a registered user with email "ali.khan@example.com"
  When the user requests a password reset for "ali.khan@example.com"
  And the user opens the reset link within 30 minutes
  And sets the new password "NewBooks2026"
  Then the user should be able to log in with "NewBooks2026"

Scenario: Expired reset link is rejected
  Given the user received a password reset link 31 minutes ago
  When the user opens the reset link
  Then the system should show the message "This link has expired"
```

### Feature: Non-functional checks (NFR-01, NFR-02, NFR-05)

```gherkin
Scenario: Search responds within the performance target
  Given the catalog contains at least 10,000 books
  When the user searches for "history"
  Then the results should be displayed within 2 seconds

Scenario: Session expires after inactivity
  Given a customer is logged in
  When the customer is inactive for 30 minutes
  And the customer tries to open "My Orders"
  Then the customer should be redirected to the login page

Scenario: Checkout can be completed using only the keyboard
  Given a customer has a book in the cart
  When the customer completes checkout using only the keyboard
  Then every field and button should be reachable with the Tab key
  And the order should be placed successfully
```

**Total: 27 scenarios across 10 features** (minimum required: 5).

---

## 7. Traceability Matrix

| FR | User Story | Gherkin scenarios (feature file) |
|---|---|---|
| FR-01 Registration | US-01 | Successful registration; Already registered email; Weak password (`registration.feature`) |
| FR-02 Login | US-02 | Successful login; Wrong password; Account lock (`login.feature`) |
| FR-03 Password reset | US-03 | Reset via link; Expired link (`password_reset.feature`) |
| FR-04 Browse | US-04 | Filter and sort (`browse_catalog.feature`) |
| FR-05 Search | US-05 | By title; By author; No results (`search.feature`) |
| FR-06 Book details | US-06 | In-stock details; Out-of-stock (`book_details.feature`) |
| FR-07 Add to cart | US-07 | Add to cart; Same book increases quantity (`cart.feature`) |
| FR-08 Update/remove cart | US-08 | Update quantity; Remove item (`cart.feature`) |
| FR-09 Cart persistence | US-09 | Guest asked to log in, cart kept (`checkout.feature`) |
| FR-10 Checkout | US-10 | Successful checkout; Stock runs out (`checkout.feature`) |
| FR-11 Payment | US-10 | Successful checkout; Payment declined (`checkout.feature`) |
| FR-12 Confirmation | US-11 | Confirmation shown and emailed (`orders.feature`) |
| FR-13 Order history | US-12 | View order history (`orders.feature`) |
| FR-14 Manage profile | US-13 | Covered by manual test cases (to be added) |
| FR-15 Admin catalog | US-14 | Covered by manual test cases (to be added) |
| NFR-01, NFR-02, NFR-05 | US-15 | Search performance; Session timeout; Keyboard checkout (`non_functional.feature`) |

---

## 8. Assumptions, Constraints and Out of Scope

**Assumptions**
- Prices are shown in a single currency (USD) and tax is calculated at checkout.
- Payments are handled by a third-party gateway (e.g. Stripe); the store never stores full card numbers.
- Only physical books are sold; shipping is domestic.
- An email service is available for confirmations and password resets.

**Constraints**
- Must comply with PCI DSS for payments and applicable data protection law for personal data.
- Must run in modern browsers without plugins.

**Out of scope (for this version)**
- E-books and audiobook downloads.
- Wishlists, reviews submission, coupons and gift cards.
- Returns and refunds workflow.
- Multi-language and multi-currency support.

---

## 9. Glossary

| Term | Meaning |
|---|---|
| FR | Functional Requirement: what the system must do. |
| NFR | Non-Functional Requirement: how well the system must do it (quality attribute). |
| User Story | Short description of a feature from the user's point of view. |
| Acceptance Criteria | Conditions a story must meet to be accepted. |
| Gherkin | Given / When / Then language for writing acceptance criteria as scenarios. |
| MoSCoW | Prioritization: Must, Should, Could, Won't have. |
| ISBN | International Standard Book Number, a unique book identifier. |
| PCI DSS | Payment Card Industry Data Security Standard. |
| WCAG | Web Content Accessibility Guidelines. |

---

## Repository Structure

```
online-book-store-requirements/
├── README.md                     # This requirement analysis document
└── features/
    ├── registration.feature
    ├── login.feature
    ├── password_reset.feature
    ├── browse_catalog.feature
    ├── search.feature
    ├── book_details.feature
    ├── cart.feature
    ├── checkout.feature
    ├── orders.feature
    └── non_functional.feature
```
