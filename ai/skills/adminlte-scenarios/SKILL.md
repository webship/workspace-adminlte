---
name: adminlte-scenarios
description: The phrases of the AdminLTE step pack (@webship-js/adminlte-steps) and of the Bootstrap pack beside it, by component, the traps of AdminLTE 4 and 3.2, and three example features that pass on the components demo site of the Webship Workspace. Use when writing or fixing webship-js scenarios for the sidebar, its tree menu, a card's tools, a chat, full screen, the color mode or the Bootstrap components of any dashboard built on AdminLTE.
---

# adminlte-scenarios

The step pack [`@webship-js/adminlte-steps`](https://github.com/webship/adminlte-steps) reads the components AdminLTE
adds to Bootstrap, on any dashboard built on AdminLTE 4 (and 3.2 where the same step holds), in a container-based (DDEV
by default) Webship Workspace or anywhere else. The Bootstrap components inside a dashboard (dialogs, drop-down menus,
tabs, alerts, form states) are the Bootstrap pack's, [`@webship-js/bootstrap-steps`](https://github.com/webship/bootstrap-steps):
load both, they share no phrase. Read the installed definitions before you write a phrase:

```bash
grep -hE "^(Given|When|Then)\(" node_modules/@webship-js/adminlte-steps/tests/step-definitions/*.steps.js
grep -hE "^(Given|When|Then)\(" node_modules/@webship-js/bootstrap-steps/tests/step-definitions/*.steps.js
```

A project gets both with `bash cmd-tools-testing.sh <site>` (a demo site of `cmd-adminlte-project.sh`) or
`bash cmd-tools-testing.sh <site> --add-steps bootstrap` then `--add-steps adminlte` (any other site, beside its
platform's pack).

## The phrases, by component

| Component | Phrases |
| --- | --- |
| Sidebar | `When I collapse the sidebar`, `When I expand the sidebar`, `Then the sidebar should be collapsed` |
| Tree menu of the sidebar | `When I expand the "Reports" sidebar menu item`, `Then the "Reports" sidebar menu item should be collapsed`, `Then the "Cards" sidebar menu item should be active` |
| Card tools | `When I collapse the "Sales" card`, `When I maximize the "Wind" card`, `When I restore the "Wind" card`, `When I remove the "Rainfall" card`, `Then the "Sales" card should be collapsed`, `Then the "Rainfall" card should not be shown`, `Then the "Sales" card should show "..."` |
| Chat | `When I open the contacts of the "Team chat" chat`, `Then the contacts of the "Team chat" chat should be hidden` |
| Full screen | `When I enter full screen`, `Then the page should not be in full screen` |
| Color mode (AdminLTE 4) | `When I switch the dashboard's color mode to "Dark"`, `Then the dashboard's color mode should be "dark"` |
| The theme | `Then the page should use the dashboard theme at version "4"` |
| Bootstrap components (the Bootstrap pack) | `When I open the "Export report" dialog`, `When I switch to the "This week" tab`, `When I open the "Account" drop-down menu`, `When I dismiss the alert "..."` |

webship-js's own steps do the rest: `I press "..."`, `I fill in "..." with "..."`, `I set the viewport to the "xs"
breakpoint`, `the page should have no serious accessibility violations`.

## Traps found on real dashboards

- **4 and 3.2 differ, and the steps say what a person sees on both.** A removed card is taken off the page on 4 and
  hidden on 3.2: `should not be shown` holds for both. A collapsed sidebar is out of the window on 4, a strip of icons
  on 3.2 at a wide width. 4 sets aria-expanded on a submenu's item and the steps check it; 3.2 sets none.
- **The color mode is AdminLTE 4's.** 3.2 has no switcher: the two color mode steps fail there with a hint. Tag such a
  scenario for the version (the demo's `@lte4`) rather than letting it run on a 3.2 site.
- **The open sidebar covers its toggle on a phone.** `When I collapse the sidebar` clicks beside it, on the overlay, as
  a person does; a plain click on the toggle would fail.
- **Things move.** The sidebar slides for 0.3 seconds, a submenu for about 0.3, a card's body too, a removed card fades.
  The steps wait for the end; never add a fixed wait after them.
- **3.2 needs the full jQuery.** Its slides use jQuery's effects, which the slim build leaves out: a menu that never
  opens on a 3.2 page may load jquery.slim.
- **The documentation's menu markup fails the audit.** AdminLTE's starter puts `role="navigation"` (4) or `role="menu"`
  (3.2) on the menu's `<ul>`, and axe's list rule flags its items: give the `<nav>` the name instead.
- **Two packs, two sets of words.** The AdminLTE pack's words were chosen not to meet other packs': "sidebar menu
  item", "the dashboard's color mode". Use them as they are.

## Examples

Three features that pass on the components demo site (`bash cmd-adminlte-project.sh <site> --install`), copied into
`tests/features/` of the project:

- `examples/sidebar-and-menu.feature`: the sidebar collapsed and expanded, a submenu, the active item.
- `examples/cards-and-chat.feature`: a card's tools, a removed card, a chat's contacts.
- `examples/inside-the-dashboard.feature`: a dialog, tabs and an alert of the Bootstrap pack, full screen.

## The book

For any automated functional testing in this work (a Gherkin feature, a step definition, choosing a
step, a test run and its failures), read the book *Automated Functional Testing Recipes* first.

- **Where.** Use the first that exists: `.claude/automated-functional-testing-recipes/` in the project,
  `~/.claude/automated-functional-testing-recipes/` (installed by webship/webship-js-ai-agent,
  webship/webship-js-skills or webship/ai-agents), or
  https://github.com/webship/webship-js-ai-agent/tree/2.0.x/automated-functional-testing-recipes
- **How.** Its `README.md` first, then the chapter that matches the task (one file per chapter,
  named by its subject), not the single complete file.
- **Which wins.** The installed webship-js package and the step pack are the source of truth for
  step phrasing. When they differ from the book, follow them and say so.
- **For AdminLTE.** Start with `ch08-modal-dialog-testing.md` (dialogs, and the sidebar that opens over the page),
  `ch07-waiting-dynamic-content.md` (why a wait names its signal, never a time),
  `ch13-responsive-mobile-testing.md` (the navigation bar on a narrow screen) and
  `ch21-when-tests-go-bad.md` (flaky, brittle and slow scenarios).
