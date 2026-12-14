@US-05 @FR-05
Feature: Search Books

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
