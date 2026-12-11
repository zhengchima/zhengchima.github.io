#!/usr/bin/env bash

# Copy the tracked site inputs so test posts never enter the real Jekyll source.
copy_integration_source() {
  local source_dir="$1"
  mkdir -p "${source_dir}/_posts"
  git ls-files -z | tar -cf - --null -T - | tar -xf - -C "${source_dir}"
}
