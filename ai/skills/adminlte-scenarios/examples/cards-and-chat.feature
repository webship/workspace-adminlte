Feature: Cards and a chat
  A card collapses to its header, fills the window and is removed from view; a chat opens its contacts.

  Scenario: A card collapses and expands
    Given I am on "/index.html"
    When I collapse the "Sales" card
    Then the "Sales" card should be collapsed
    And the "Sales" card should not show "1,284 orders"
    When I expand the "Sales" card
    Then the "Sales" card should be expanded

  Scenario: A card is maximized, restored and removed
    Given I am on "/cards.html"
    When I maximize the "Wind" card
    Then the "Wind" card should be maximized
    When I restore the "Wind" card
    And I remove the "Rainfall" card
    Then the "Rainfall" card should not be shown

  Scenario: The contacts of a chat
    Given I am on "/chat.html"
    When I open the contacts of the "Team chat" chat
    Then the contacts of the "Team chat" chat should be shown
