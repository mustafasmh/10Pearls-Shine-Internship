@US-10 @FR-10 @FR-11
Feature: Checkout and Payment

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
