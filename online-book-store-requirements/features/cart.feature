@US-07 @US-08 @FR-07 @FR-08
Feature: Shopping Cart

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
