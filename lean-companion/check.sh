#!/bin/bash
# Build the GNA enforcement companion and verify it carries no sorry/admit.
# The model file itself ends with `#print axioms` lines for every headline
# theorem; their output appears when this script runs.
set -e
cd "$(dirname "$0")"
LEAN_BIN="${LEAN:-$(command -v lean || echo "$HOME/.elan/bin/lean")}"
"$LEAN_BIN" GnaEnforcement.lean
if grep -nE '(^|[^a-zA-Z])sorry([^a-zA-Z]|$)|(^|[^a-zA-Z])admit([^a-zA-Z]|$)' GnaEnforcement.lean | grep -v 'no `sorry'; then
  echo "CHECK FAILED: sorry/admit found" >&2
  exit 1
fi
echo "CHECK PASSED: builds green, no sorry/admit"
