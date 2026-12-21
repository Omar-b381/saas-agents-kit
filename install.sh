#!/bin/sh
# SaaS Agents Kit v2.15.1 installer.
# Copies the kit into a target project directory.
# Refuses to overwrite ANY existing file: every destination is checked
# first, and if any conflict exists the script aborts listing them all
# without copying anything.
# No network access. No sudo. POSIX sh.

set -eu

if [ "$#" -ne 1 ]; then
    printf 'Usage: sh install.sh /path/to/your-project\n' >&2
    exit 1
fi

TARGET_DIR="$1"

# Directory containing this script (the kit root).
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

if [ ! -d "$TARGET_DIR" ]; then
    printf 'Error: target directory does not exist: %s\n' "$TARGET_DIR" >&2
    printf 'Create it first, then re-run this installer.\n' >&2
    exit 1
fi

# Resolve target to an absolute path for clear messages.
TARGET_DIR=$(CDPATH= cd -- "$TARGET_DIR" && pwd)

if [ "$TARGET_DIR" = "$SCRIPT_DIR" ]; then
    printf 'Error: target directory is the kit directory itself.\n' >&2
    exit 1
fi

# Items to copy, relative to the kit root. Directories are copied
# recursively; every file inside them is conflict-checked individually.
ITEMS=".claude AGENTS.md CLAUDE.md PROJECT.md docs scripts THIRD_PARTY THIRD_PARTY_NOTICES.md"

# --- Phase 1: collect the full list of source files and check conflicts.
CONFLICTS=""
MISSING=""

for item in $ITEMS; do
    src="$SCRIPT_DIR/$item"
    if [ ! -e "$src" ]; then
        # Optional items (e.g. docs/) may be absent; note and skip.
        MISSING="$MISSING $item"
        continue
    fi
    if [ -d "$src" ]; then
        # List every file under the directory, relative to the kit root.
        file_list=$(cd "$SCRIPT_DIR" && find "$item" -type f | sort)
        for rel in $file_list; do
            if [ -e "$TARGET_DIR/$rel" ] || [ -L "$TARGET_DIR/$rel" ]; then
                CONFLICTS="$CONFLICTS
  $TARGET_DIR/$rel"
            fi
        done
    else
        if [ -e "$TARGET_DIR/$item" ] || [ -L "$TARGET_DIR/$item" ]; then
            CONFLICTS="$CONFLICTS
  $TARGET_DIR/$item"
        fi
    fi
done

if [ -n "$CONFLICTS" ]; then
    printf 'Aborting: these destination files already exist and will NOT be overwritten:%s\n' "$CONFLICTS" >&2
    printf '\nNothing was copied. Move or merge those files yourself, then re-run.\n' >&2
    exit 1
fi

# --- Phase 2: copy. No destination file exists, so nothing is overwritten.
for item in $ITEMS; do
    src="$SCRIPT_DIR/$item"
    if [ ! -e "$src" ]; then
        continue
    fi
    if [ -d "$src" ]; then
        mkdir -p "$TARGET_DIR/$item"
        # Copy contents recursively without following into existing files
        # (phase 1 already proved none of the destinations exist).
        (cd "$SCRIPT_DIR" && find "$item" -type d -exec mkdir -p "$TARGET_DIR/{}" \;)
        (cd "$SCRIPT_DIR" && find "$item" -type f | while IFS= read -r rel; do
            cp "$SCRIPT_DIR/$rel" "$TARGET_DIR/$rel"
        done)
        printf 'Copied directory: %s/\n' "$item"
    else
        cp "$src" "$TARGET_DIR/$item"
        printf 'Copied file: %s\n' "$item"
    fi
done

if [ -n "$MISSING" ]; then
    printf 'Note: not present in kit, skipped:%s\n' "$MISSING"
fi

printf '\nSaaS Agents Kit v2.15.1 installed into: %s\n' "$TARGET_DIR"
printf '\nNext steps:\n'
printf '  1. MANDATORY: run /onboard immediately, before any other command.\n'
printf '     It fills PROJECT.md with verified facts (product, stack, exact\n'
printf '     commands, tenancy, plans, payments, design tokens, metrics).\n'
printf '     (See examples/PROJECT.example.md in the kit for a worked example.)\n'
printf '     No other command until PROJECT.md is filled: a blank PROJECT.md\n'
printf '     starves the agents and invalidates reviews.\n'
printf '  2. Run /validate before any large build: who pays, what evidence,\n'
printf '     what are the kill criteria?\n'
printf '  3. Using VS Code Copilot or Google Antigravity? Generate their formats\n'
printf '     from the same source:\n'
printf '       python3 scripts/sync-copilot.py      (creates .github/ agents/prompts/skills)\n'
printf '       python3 scripts/sync-antigravity.py  (creates .agents/ + GEMINI.md)\n'
printf '  4. Human gates reminder: explicit human approval is required before\n'
printf '     architecture decisions, production migrations, deploys, billing\n'
printf '     changes, customer-data access, deletion, and spending.\n'
printf '     No auto-merge. No auto-deploy.\n'
