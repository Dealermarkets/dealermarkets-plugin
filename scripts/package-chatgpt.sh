#!/bin/sh
# Builds the ChatGPT plugin ZIP (Agent Plugins format) into dist/.
# Layout at the ZIP root: plugin.json, mcp.json, LICENSE, skills/, assets/icon.png.
# The skills, licence and icon come from the Claude plugin in dealermarkets/.
set -eu

root="$(cd "$(dirname "$0")/.." && pwd)"
version="$(sed -n 's/^  "version": "\(.*\)",$/\1/p' "$root/chatgpt/plugin.json")"
out="$root/dist/dealermarkets-$version.zip"
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT

plugin="$root/dealermarkets"
cp "$root/chatgpt/plugin.json" "$root/chatgpt/mcp.json" "$plugin/LICENSE" "$stage/"
cp -R "$plugin/skills" "$stage/skills"
mkdir -p "$stage/assets"
cp "$plugin/.claude-plugin/icon.png" "$stage/assets/icon.png"

mkdir -p "$root/dist"
rm -f "$out"
(cd "$stage" && zip -qrX "$out" . -x '*.DS_Store')
echo "$out"
