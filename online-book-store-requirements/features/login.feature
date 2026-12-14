@US-02 @FR-02
Feature: User Login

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
