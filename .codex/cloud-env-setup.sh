#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=.codex/cloud-env-common.sh
. "$SCRIPT_DIR/cloud-env-common.sh"

install_node_runtime
install_package_manager
persist_node_runtime

node --version
npm --version
