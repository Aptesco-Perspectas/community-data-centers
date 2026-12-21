#!/bin/bash
# Build the GNA enforcement companion and verify it is proof-clean:
#  1. the file compiles;
#  2. the axioms reported by the file's own `#print axioms` lines — the
#     compiler's output, parsed programmatically — contain nothing outside
#     the standard set {propext, Classical.choice, Quot.sound} (in
#     particular, no `sorryAx`);
#  3. the source carries no sorry/admit token.
set -e
cd "$(dirname "$0")"
LEAN_BIN="${LEAN:-$(command -v lean || echo "$HOME/.elan/bin/lean")}"

OUT="$("$LEAN_BIN" GnaEnforcement.lean 2>&1)" || {
  echo "CHECK FAILED: lean build failed" >&2
  printf '%s\n' "$OUT" >&2
  exit 1
}
printf '%s\n' "$OUT"

# --- Axioms assertion, on the compiler's output (not the source text) ---
# `#print axioms` lines look like:
#   'theorem_name' depends on axioms: [propext, Classical.choice, Quot.sound]
#   'theorem_name' does not depend on any axioms
if ! printf '%s\n' "$OUT" | grep -q 'depends on axioms\|does not depend on any axioms'; then
  echo "CHECK FAILED: no #print axioms output found; the axioms assertion would be vacuous" >&2
  exit 1
fi
AXIOMS="$(printf '%s\n' "$OUT" \
  | sed -n 's/.*depends on axioms: \[\(.*\)\].*/\1/p' \
  | tr ',' '\n' \
  | sed 's/^[[:space:]]*//; s/[[:space:]]*$//' \
  | grep -v '^$' \
  | sort -u || true)"
BAD="$(printf '%s\n' "$AXIOMS" | grep -vxE 'propext|Classical\.choice|Quot\.sound' || true)"
if [ -n "$BAD" ]; then
  echo "CHECK FAILED: disallowed axioms in #print axioms output: $BAD" >&2
  exit 1
fi

# --- Source-text grep for sorry/admit ---
if grep -nE '(^|[^a-zA-Z])sorry([^a-zA-Z]|$)|(^|[^a-zA-Z])admit([^a-zA-Z]|$)' GnaEnforcement.lean | grep -v 'no `sorry'; then
  echo "CHECK FAILED: sorry/admit found" >&2
  exit 1
fi
echo "CHECK PASSED: builds green, axioms standard-only, no sorry/admit"
