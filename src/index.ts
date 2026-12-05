/**
 * AdminLTE for Webship Workspace: a plugin for AdminLTE, the admin dashboard theme built on Bootstrap.
 *
 * What the package carries is placed by the installer from the manifest: the builder in the sites
 * folders, its functions, argparse and machine files (the static server it uses off DDEV, and a
 * first feature) under core/scripts/plugins/adminlte/, its AI items (ai/) in the AI folders. The
 * builder serves the components demo site of the step pack (@webship-js/adminlte-steps) in a
 * container, on DDEV, Docker Compose, Podman or Kubernetes, so the pack and a person have a site
 * with every component on it. The pack itself goes into any other project with the core's
 * `cmd-tools-testing.sh <project> --add-steps bootstrap` and `--add-steps adminlte`. The dashboard needs nothing drawn for it: the
 * builder is in the Build list because it is a cmd-*-project.sh, the row menus are the core's, the
 * AI items are listed like any other. What register() adds is what the assistant is told.
 *
 * Everything the dashboard is asked for goes through `api`; this package requires nothing from the
 * dashboard's own files, so it can be installed from npm and removed without a trace.
 */

import type { PluginApi } from '@webship.co/workspace-plugin-api';

/** The plugin's name, which its functions are named after. */
export const PLATFORM = 'adminlte';

/** The commands the installer places in every sites folder. */
export const COMMANDS = ['cmd-adminlte-project.sh'];

/** The agents the installer places in the AI Agents folder. */
export const AGENTS = ['adminlte-ui-builder', 'adminlte-tester'];

/** The skill the installer places in the AI Skills folder (a folder each, with its SKILL.md). */
export const SKILLS = ['adminlte-scenarios'];

/** The slash command the installer places in the AI Commands folder. */
export const AI_COMMANDS = ['adminlte-test'];

/** The prompts the installer places in the AI Prompts folder: whole launch commands for a new session. */
export const PROMPTS = ['adminlte-build-and-test', 'adminlte-scenarios-for-a-site'];

/** What the assistant is told about AdminLTE in this workspace. */
export function assistantContext(): string {
  return [
    'AdminLTE (a plugin, @webship.co/workspace-adminlte): its builder serves the components demo site of the step pack',
    '@webship-js/adminlte-steps in a container, with `bash cmd-adminlte-project.sh <name> --install` from a sites folder',
    '(dev, test, sandboxes, demos): a made-up dashboard with AdminLTE\'s sidebar and its tree menu, cards with their tools, a',
    'chat\'s contacts, full screen and the color mode, and the Bootstrap components inside it, at https://<name>.ddev.site;',
    '`--adminlte 3.2` serves the same pages on AdminLTE 3.2, and `--runtime docker`, `podman` or `kubernetes` serves the site',
    'there, at the address that runtime gives (the build prints it). It is static: there is no database and there are no accounts.',
    '`bash cmd-tools-testing.sh <name>` sets up webship-js with the AdminLTE pack and, beside it, the Bootstrap pack',
    '(@webship-js/bootstrap-steps, for the dialogs, menus, tabs and alerts inside a dashboard) on such a site; on any other',
    'project whose dashboard uses AdminLTE, `bash cmd-tools-testing.sh <project> --add-steps bootstrap` then `--add-steps adminlte`',
    'adds both beside the platform\'s own. The AdminLTE pack shares no phrase with the Bootstrap pack.',
    `For building or checking a dashboard made with AdminLTE, hand over to the agent \`${AGENTS[0]}\`; for testing one, to \`${AGENTS[1]}\`.`,
    `The plugin also places the skill ${SKILLS.map((a) => `\`${a}\``).join(', ')} (the step packs' phrases, by component) in ai-skills/,`,
    `the command ${AI_COMMANDS.map((a) => `\`/${a} <site>\``).join(', ')} in ai-commands/ and the prompts ${PROMPTS.map((a) => `\`${a}\``).join(' and ')} in ai-prompts/.`,
    'Never run node, npm or npx on the host for a project.',
  ].join(' ');
}

export function register(api: PluginApi): void {
  api.addAssistantContext(assistantContext);
}
