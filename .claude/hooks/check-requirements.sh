#!/usr/bin/env bash
# This hook checks if the modified file is a requirements.md file in the docs/specs directory. If so, it outputs a message reminding the user to check that each acceptance criterion has at least one test referencing it, and to list any criteria without tests or with obsolete tests.
file=$(jq -r '.tool_input.file_path // empty')

if [[ "$file" =~ docs/specs/[^/]+/requirements\.md$ ]]; then
  jq -n --arg f "$file" '{
    hookSpecificOutput: {
      hookEventName: "PostToolUse",
      additionalContext: ("The file " + $f + " has been modified. Please verify that each acceptance criterion has at least one test referencing it, and list any criteria without tests or with obsolete tests. Do not modify code.")
    }
  }'
fi
exit 0