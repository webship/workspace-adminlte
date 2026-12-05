Feature: The dashboard answers and its components work
  As the owner of the demo dashboard
  I want its pages to load AdminLTE's style sheet and its components to move
  So that a build that came out broken is caught before anything else is tested

  # Placed by the workspace's testing setup as a starting point: it is yours to change. It holds on
  # the pages of AdminLTE 4 and on those of 3.2 (cmd-adminlte-project.sh --adminlte 3.2).

  @critical
  Scenario: The home page is served with AdminLTE's style sheet
    Given I am on the homepage
    Then the response status code should be 200
    And the page should use the dashboard theme
    And I should see "Field Office"

  @critical
  Scenario: The sidebar's menu opens a submenu
    Given I am on "/index.html"
    When I expand the "Reports" sidebar menu item
    Then the "Reports" sidebar menu item should be expanded

  Scenario: A card collapses and expands
    Given I am on "/index.html"
    When I collapse the "Sales" card
    Then the "Sales" card should be collapsed
    When I expand the "Sales" card
    Then the "Sales" card should be expanded

  Scenario: A dialog inside the dashboard opens and closes
    Given I am on "/components.html"
    When I open the "Export report" dialog
    Then the "Export report" dialog should show "exported as a spreadsheet"
    When I press Escape in the "Export report" dialog
    Then no dialog should be shown
