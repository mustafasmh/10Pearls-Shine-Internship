@US-01 @FR-01
Feature: User Registration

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
