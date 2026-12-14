@US-04 @FR-04
Feature: Browse Catalog

  Scenario: Filter books by category and sort by price
    Given the user is on the catalog page
    When the user selects the category "Science Fiction"
    And the user sorts by "Price: Low to High"
    Then only "Science Fiction" books should be displayed
    And the books should be ordered from lowest to highest price
