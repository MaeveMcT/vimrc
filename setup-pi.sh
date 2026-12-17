#!/bin/bash
set -e

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
source_dir="$repo_dir/.pi/agent"
agent_dir="${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}"
settings="$agent_dir/settings.json"

umask 077
mkdir -p "$agent_dir/themes" "$agent_dir/extensions"
cp "$source_dir/themes/lilac-crab.json" "$agent_dir/themes/lilac-crab.json"
cp "$source_dir/extensions/lilac-crab-header.ts" "$agent_dir/extensions/lilac-crab-header.ts"

instructions="$agent_dir/AGENTS.md"
if [ ! -e "$instructions" ] && [ ! -L "$instructions" ]; then
	cp "$source_dir/AGENTS.md" "$instructions"
elif ! cmp -s "$source_dir/AGENTS.md" "$instructions"; then
	printf 'Keeping existing Pi instructions at %s\n' "$instructions"
fi

if [ ! -e "$settings" ] && [ ! -L "$settings" ]; then
	cp "$source_dir/settings.json" "$settings"
	exit 0
fi

if ! command -v node >/dev/null 2>&1; then
	printf 'Kept existing Pi settings. Run bash "%s/setup-pi.sh" after Node.js is available to merge preferences.\n' "$repo_dir" >&2
	exit 0
fi

node - "$source_dir/settings.json" "$settings" <<'JS'
const { mkdtempSync, readFileSync, realpathSync, renameSync, rmSync, writeFileSync } = require('node:fs');
const { dirname, join } = require('node:path');
const [, , defaultsPath, settingsPath] = process.argv;

function readSettings(path) {
  let value;
  try {
    value = JSON.parse(readFileSync(path, 'utf8').replace(/^\uFEFF/, ''));
  } catch {
    throw new Error(`Cannot read ${path} as JSON; Pi settings were not changed.`);
  }
  if (!value || typeof value !== 'object' || Array.isArray(value)) {
    throw new Error(`Expected a JSON object in ${path}; Pi settings were not changed.`);
  }
  return value;
}

try {
  const defaults = readSettings(defaultsPath);
  const current = readSettings(settingsPath);
  const merged = { ...current, ...defaults };
  if (JSON.stringify(current) !== JSON.stringify(merged)) {
    // Replace the file atomically and keep any existing settings symlink intact.
    const target = realpathSync(settingsPath);
    const temporaryDir = mkdtempSync(join(dirname(target), '.settings-'));
    try {
      const temporaryFile = join(temporaryDir, 'settings.json');
      writeFileSync(temporaryFile, `${JSON.stringify(merged, null, 2)}\n`, { mode: 0o600 });
      renameSync(temporaryFile, target);
    } finally {
      rmSync(temporaryDir, { recursive: true, force: true });
    }
  }
} catch (error) {
  console.error(error.message);
  process.exitCode = 1;
}
JS
