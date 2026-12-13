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

if [[ "$#" -eq 1 && "$1" == "--version" ]]; then
  exec "${PREFIX_DIR}/bin/bazel-real" "$@"
elif [[ "$*" != *"--output_user_root"* ]]; then
  exec "${PREFIX_DIR}/bin/bazel-real" --output_user_root "${PREFIX_DIR}/share/bazel" "$@"
else
  exec "${PREFIX_DIR}/bin/bazel-real" "$@"
fi
