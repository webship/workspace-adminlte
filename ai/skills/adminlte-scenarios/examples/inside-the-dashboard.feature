Feature: Inside the dashboard
  The Bootstrap components of a dashboard are driven by the Bootstrap pack's steps; full screen by this pack's.

  Scenario: A dialog opens and closes
    Given I am on "/components.html"
    When I open the "Export report" dialog
    Then the "Export report" dialog should show "exported as a spreadsheet"
    When I press Escape in the "Export report" dialog
    Then no dialog should be shown

  Scenario: Tabs and an alert
    Given I am on "/components.html"
    When I switch to the "This week" tab
    Then the "This week" tab should be active
    When I dismiss the alert "The backup finished"
    Then I should not see the alert "The backup finished"

  Scenario: Full screen and back
    Given I am on "/index.html"
    When I enter full screen
    Then the page should be in full screen
    When I leave full screen
    Then the page should not be in full screen
