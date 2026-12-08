#!/bin/bash

# This test is executed against an auto-generated devcontainer.json that
# includes the 'starship' Feature with no options, so all options fall back
# to their defaults from devcontainer-feature.json.
#
# Run it locally with:
#
#    devcontainer features test \
#                   --features starship \
#                   --skip-scenarios \
#                   --base-image debian:latest \
#                   /path/to/this/repo

set -e

# Provides the 'check' and 'reportResults' commands.
source dev-container-features-test-lib

check "starship is installed" starship --version
check "default version is installed" bash -c "starship --version | grep -q '1.28.0'"
check "starship config exists" test -f /etc/starship.toml
check "bash is initialized with starship" grep -q 'starship init bash' /etc/bash.bashrc

reportResults
