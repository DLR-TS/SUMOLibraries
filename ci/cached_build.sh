#!/bin/bash
# Restore a prebuilt library from a GitHub pre-release or build it and upload the result.
#
# usage: cached_build.sh <name> <version> <build-script> [build args...]
#
# The build script must install into install/<name>-<version>/.
# The release tag contains a hash of the build script, so changing the
# script automatically invalidates the cached build.
# Requires: gh (with GH_TOKEN set), 7z, sha256sum
set -euo pipefail

name=$1
version=$2
script=$3
shift 3

dir="$name-$version"
hash=$(cat "$script" <(printf '%s\n' "$@") | sha256sum | cut -c1-8)
tag="deps-$dir-$hash"
asset="$dir.zip"

if gh release download "$tag" --pattern "$asset" --clobber; then
    7z x -bso0 -y "$asset" -oinstall
    echo "Restored $dir from release $tag"
    exit 0
fi

echo "No cached build for $tag, building $dir"
bash "$script" "$version" "$@"

# forks and PRs have no write permission, so only upload on push
if [[ "${GITHUB_EVENT_NAME:-}" == push ]]; then
    (cd install && 7z a -bso0 "../$asset" "$dir")
    # another job may have created the release in the meantime
    gh release create "$tag" "$asset" --prerelease --title "$tag" --notes "Build cache for $dir" ||
        gh release upload "$tag" "$asset" --clobber
fi
