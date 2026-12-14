@US-11 @US-12 @FR-12 @FR-13
Feature: Order Confirmation and History

  Scenario: Order confirmation is shown and emailed
    Given a customer has completed payment successfully
    Then the confirmation page should show a unique order number, the items, the total and the estimated delivery date
    And a confirmation email should be sent to the customer within 5 minutes
    And the cart should be empty

  Scenario: View order history
    Given a logged-in customer has placed 2 orders
    When the customer opens "My Orders"
    Then the system should list 2 orders with order number, date, total and status
