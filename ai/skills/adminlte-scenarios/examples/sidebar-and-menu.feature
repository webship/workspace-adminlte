Feature: The sidebar and its menu
  The sidebar slides away and back with its toggle; an item of its tree menu slides its submenu open and shut.

  Scenario: The sidebar collapses and expands
    Given I am on "/index.html"
    When I collapse the sidebar
    Then the sidebar should be collapsed
    When I expand the sidebar
    Then the sidebar should be expanded

  Scenario: A submenu opens and closes
    Given I am on "/index.html"
    When I expand the "Reports" sidebar menu item
    Then the "Reports" sidebar menu item should be expanded
    When I collapse the "Reports" sidebar menu item
    Then the "Reports" sidebar menu item should be collapsed

  Scenario: The page in a submenu is active
    Given I am on "/cards.html"
    Then the "Cards" sidebar menu item should be active
    And the "Dashboard" sidebar menu item should not be active
