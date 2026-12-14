@NFR-01 @NFR-02 @NFR-05
Feature: Non-functional checks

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
