#!/bin/bash

PREFIX_DIR=$(dirname "${BASH_SOURCE[0]}")
# Make PREFIX_DIR absolute
if [[ $(uname) == 'Linux' ]]; then
  PREFIX_DIR=$(readlink -f "${PREFIX_DIR}")
else
  PREFIX_DIR=$(cd "${PREFIX_DIR}" && pwd -P)
fi

# Go one level up
PREFIX_DIR=$(dirname "${PREFIX_DIR}")

# FIXME: Since migrating to gRPC 1.78.0, we are seeing spurious hangs with
# the client/server setup on macOS. Remove again if those are gone.
BATCH_ARG=()
if [[ $(uname) == "Darwin" ]]; then
  BATCH_ARG=("--batch")
fi

if [[ "$#" -eq 1 && "$1" == "--version" ]]; then
  exec "${PREFIX_DIR}/bin/bazel-real" "$@"
elif [[ "$*" != *"--output_user_root"* ]]; then
  exec "${PREFIX_DIR}/bin/bazel-real" "${BATCH_ARG[@]}" --output_user_root "${PREFIX_DIR}/share/bazel" "$@"
else
  exec "${PREFIX_DIR}/bin/bazel-real" "${BATCH_ARG[@]}" "$@"
fi
