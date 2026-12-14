@US-03 @FR-03
Feature: Password Reset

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
