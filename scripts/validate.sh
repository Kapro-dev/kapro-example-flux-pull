#!/usr/bin/env bash
set -euo pipefail

mapfile -t files < <(find clusters bundles pipelines releases flux -type f \( -name "*.yaml" -o -name "*.yml" \) | sort)

ruby -e 'require "yaml"; ARGV.each { |file| YAML.load_stream(File.read(file)) }' "${files[@]}"

echo "Flux pull example YAML syntax parsed successfully."
