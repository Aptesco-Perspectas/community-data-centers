# Lean companion — what this proof does and does not certify

`GnaEnforcement.lean` is a Lean 4 model of the enforcement logic in the
[Good Neighbor Agreement Template](../good-neighbor-agreement-template.md).
It exists so the template's central claim — that its machinery actually
connects, from a monitored exceedance to a remedy a community can reach —
can be checked mechanically, not just read and believed.

The template's prose remains operative. Where the prose and this model
disagree, the disagreement is a finding to reconcile, never a silent
override in either direction. This companion is not legal advice; it
does not certify that the agreement is well-drafted, and it does not
certify that any court or tribunal would enforce an adopted agreement
in any particular way.

## What is modelled

- The six enforcement features the template is built around — community
  seat, enforceable limits, discontinuance remedy, decommissioning
  security, successor binding, and independent monitoring — including a
  comparison instance for the closest prior-art template, scored on the
  same features.
- The Article 10 ladder: notice, cure, the breaches not subject to cure
  (§10.4), entitlement, and discontinuance — including the result that
  without a discontinuance clause the ladder cannot reach a halt at all
  (`suggestion_box`), and that a halt requires a third party's act
  (`arbiter_necessity`).
- Derived classification: §10.1 materiality (including §10.1(a)'s counting
  rules), §10.4 curability, and the §5.8 / §11.6 draw conditions are
  derived from a facility-state record rather than assumed. The only
  judgment inputs left are §10.1(i)'s catch-all and §10.1(h)'s qualifier.
- Article 12 transfer mechanics and §11.8 coverage continuity: coverage
  never gaps across a security swap, and the secured amount can only be
  decreased by the community side.
- Governance validity for Articles 3–4: the community-majority invariant
  holds across vacancy, conversion, and removal, for both bodies.
- The payment lifecycle (§§5.2–5.5) and the two draw instruments kept
  separate, with bridge theorems stating exactly where an earlier
  single-draw model was over-gated.
- Monitor coverage derived from the Article 8 verifier assignment, and
  the §8.2.2 selection protocol's bounded interference.

## What is not modelled

The full list is the ambiguity ledger at the top of `GnaEnforcement.lean`
(entries L1–L27), which is part of the published artifact on purpose.
The load-bearing limits, in brief:

- Enforceability is modelled as the existence of a remedy path through
  the agreement's own machinery — not as a prediction of what a court
  would do (L2). The court or tribunal is trusted to act when seized of
  an entitled claim (L3).
- Cure periods are steps, not durations: the model proves ordering,
  never timing (L4). Monitored values and counting fields are supplied
  as state; the model classifies a snapshot and does not run the clocks
  or verify measurements (L1, L13).
- Amounts are not tracked — draw caps, installment amounts, and fund
  balances live in the text (L18). Whether a decommissioning estimate
  is adequate is engineering judgment the model cannot check (L16).
- Two provisions adopted on 2026-12-20 are recorded as adopted prose
  not yet modelled: the optional §10.9 lender notice/cure/step-in
  window (L22) and the §7.2.6 tiered drought step-down (L23). The
  theorems read as if §10.9 were deleted, which is the template's
  default.
- Three readings taken at the 2026-12-20 second review are recorded
  rather than assumed: §8.3.4's community-sampling channel covers
  only the two channels the text names — sound readings and water
  samples — so the energy limit has one independent channel, not two
  (L24); the generator and traffic verifier assignments rest on
  §8.1's blanket non-operator rule rather than named verifiers
  (L25, L26); and §10.3's sentence making the catch-all's own 30 days
  the cure period is a timing fact the step model does not represent
  (L27).
- The amendment gate and a model of the co-op outline are not built.

## Running the check

You need Lean 4. The toolchain is pinned in `lean-toolchain`
(`leanprover/lean4:v4.36.0`); the model uses core Lean only, no Mathlib,
so there is nothing else to fetch. With [elan](https://github.com/leanprover/elan)
installed, from this directory:

```sh
bash check.sh
```

The script builds the file, prints the axiom audit for every headline
theorem (only Lean's standard axioms — `propext` and `Quot.sound` —
or none), and fails if any `sorry` or `admit` is present.
A clean run ends with `CHECK PASSED`.

## License

Published under the same terms as the documents it accompanies:
Creative Commons Attribution 4.0 International (CC BY 4.0) — see
[../LICENSE](../LICENSE), with attribution to Aptesco Perspectas LLC
and a link to https://aptesco.com.
