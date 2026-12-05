#!/usr/bin/env bash

# workspace-name: AdminLTE (components demo site)

# Installed by the AdminLTE plugin (plugins.sh --install adminlte); __WORKSPACE__ is the workspace it was installed into.
#
# Serve the components demo site of the AdminLTE step pack in a container, at the project's address
# (https://<name>.ddev.site on DDEV): a made-up dashboard with AdminLTE's sidebar, tree menu, card tools,
# chat and the Bootstrap components inside it. With --install the site is checked once it is served.
# A static site: it has no database and no accounts. DDEV by default; --runtime docker, podman or
# kubernetes serves it there.

# Bootstrap.
# Find the workspace tooling from this script, so a fresh clone needs no setup.
WORKSPACE_SCRIPTS="${WORKSPACE_SCRIPTS:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../core/scripts" && pwd)}";
source ${WORKSPACE_SCRIPTS}/bootstrap.sh || exit 1 ;

# Load workspace settings.
eval $(parse_yaml ${WORKSPACE_CONFIG}/workspace.__WORKSPACE__.settings.yml);

# Where the demo site comes from: the step pack's repository, its branch, and the version of AdminLTE to
# serve (4, or 3.2 for the pages of AdminLTE 3.2).
site_source="https://github.com/webship/adminlte-steps.git";
site_source_ref="2.0.x";
site_adminlte_version="4";

# Distribution.
distribution_name="adminlte";
distribution_title="AdminLTE";
distribution_webroot="site";

ARGPARSE_DESCRIPTION="Build a ${distribution_title} project in __WORKSPACE__"
# The args file comes with the plugin: core/scripts/plugins/adminlte/ is where plugins.sh --install puts it.
source ${WORKSPACE_SCRIPTS}/plugins/adminlte/args/arg-adminlte.sh || exit 1 ;

shift $#;

adminlte_build ;
