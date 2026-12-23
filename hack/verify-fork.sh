#!/bin/sh
# An upstream merge must not bring back other platforms, or image builds and
# registry credentials for pull requests.
set -eu
cd "$(dirname "$0")/.."
yq -o=json .github/workflows/linux.yaml | jq -e '
  .on.push.branches == ["isityael/dhi-hardening"] and
  ([.jobs.build.steps[] | select(tostring | test("secrets[.]|docker|make container"))]
    | length == 2 and all(.if == "github.event_name == '\''push'\''"))' > /dev/null
grep -qx 'ALL_ARCH.linux = amd64' Makefile
grep -qx 'ALL_OS_ARCH = linux-amd64' Makefile
