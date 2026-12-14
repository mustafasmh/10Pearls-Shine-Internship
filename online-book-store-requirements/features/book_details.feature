@US-06 @FR-06
Feature: Book Details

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
