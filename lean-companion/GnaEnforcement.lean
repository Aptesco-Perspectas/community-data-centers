/-!
# GnaEnforcement — a formal companion to the Good Neighbor Agreement template

A Lean 4 model (core Lean only, no Mathlib) of the enforcement logic of the
Aptesco Perspectas *Good Neighbor Agreement* template for data center
facilities (published in the `community-data-centers` repository), plus the
closest prior-art template scored against the same features: the NAACP's
*Community Benefits Agreement Template for Data Centers* (2026). The NAACP
scores used in this file are stated inline, feature by feature, at the
`naacpTemplate` instance below and in ledger entries L8–L9; they are this
file's own assessment of that published template, not a citation of any
external scoring document.

The definitions are the reviewable artifact. The template's prose remains
operative: where the prose and this model disagree, the disagreement is a
finding to reconcile, never a silent override in either direction. When the
template changes, this model changes in the same step and must still build
(`check.sh`).

Grounding in the template (article numbers are the template's):
- Oversight Committee and its powers: Article 3 (esp. §§3.2, 3.5, 3.8, 3.9).
- Operating Limits: Article 7. Monitoring by an Independent Monitor: Article 8.
- Notice of breach, cure, discontinuance: Article 10 (definition §10.1, notice
  §10.2, cure period §10.3, breaches not subject to cure §10.4, remedies §10.5,
  operator's consent to injunctive relief §10.6, emergency relief §10.7).
- Payment Letter of Credit draw: §§5.7–5.9 (draw right §5.8).
- Decommissioning and site restoration security: Article 11 (draw §11.6).
- Successors: Article 12 (assumption as a condition of transfer §12.2).
- Dispute resolution: Article 13 (decision step §13.4; enforcement not delayed
  by the ladder §13.5).

Stages: Stage 1 (2026-12-18) built the enforcement machine with the facts
of a case (`Case`) assumed as inputs. Stage 2 (2026-12-18) builds the
coverage audit's shortlist, item by item, each landing green before the
next began. Item 1 adds a derived-classification layer after the
successor-invariance section: §10.1 materiality, §10.4 curability, and the
§5.8 / §11.6 draw conditions are derived from a facility-state record, and
`caseOf` connects the derived layer to the Stage 1 machine. Item 2 models
Article 12 transfer mechanics and §11.8 coverage continuity. Item 3 is
the governance-validity package for Articles 3–4. Item 4 splits the draw
into its two instruments (`Step2`) and models the §§5.2–5.5 payment
lifecycle. Item 5 derives monitor coverage from the Article 8 assignment
and proves the §8.2.2 selection protocol's bounded interference. The
audit's runner-up (the amendment gate) is not built; the co-op model is a
separate companion, not part of this file.

Reconciliation fold (2026-12-20): the template was amended on this
model's findings (reconciliation candidates 0–5, plus candidates 7–8
from the Gemini-review addendum) and this model was updated in the
same step. Abandonment is now §10.1(f), and the category labels below
are re-mapped to the amended numbering — (f) abandonment,
(g) decommissioning, (h) representation, (i) catch-all. §10.1(c)
names the §11.2 posting deadline expressly. §11.6(a)'s restart window
is anchored to the start of the cessation (L14 discharged). §11.6(b)
cross-refers to §10.1(g), so the text now states the shared
`decomOverdue` condition once, as this model does. §4.2(c) carries
§3.2(c)'s conversion machinery (L17 updated). The adopted §10.9
lender window and §7.2.6 tiered drought step-down are recorded as
adopted prose not yet modelled (L22, L23).

Second review (2026-12-20): the model was re-traced against the
amended template section by section. Three comment/ledger
corrections landed (L17's stale asymmetry claim; item 5's verifier
citations; `samplingCovers`' description of §8.3.4), and four
judgment calls were then taken and recorded in the ledger:
`samplingCovers` no longer carries energy, which §8.3.4 does not
name (L24); the generator and traffic verifier assignments, which
rest on §8.1's blanket rule rather than named verifiers, are ledger
entries in their own right (L25, L26); and §10.3's catch-all cure
sentence is named as a point the steps-not-durations abstraction
does not represent (L27).

## Ambiguity ledger — what this model does NOT check

- L1 (materiality is derived; two residues remain): Stage 1 took Material
  Breach as an input (`Case.material`). The Stage 2 layer derives §10.1's
  categories from facility state (`material`), including §10.1(a)'s
  counting rules. What remains input is exactly the `Judgment` record:
  §10.1(i)'s catch-all, and §10.1(h)'s qualifier (whether a false
  representation changes the obligations owed — the falsity itself is
  state). The monitored values the counting rules consume are facts,
  recorded in `FacilityState`, not verified by the model (see L13).
  Stage 1's theorems are unchanged: they quantify over `Case`, and
  `caseOf` now exhibits derived cases.
- L2 (enforceability is a path, not a prediction): "enforceable" is modelled
  as the existence of a remedy path through the agreement's own machinery.
  The model does not predict what any court or tribunal would in fact do.
- L3 (the Arbiter is trusted): the `arbiter` actor abstracts the court or
  arbitral tribunal of §10.5(a)–(b) and §13.4 (Option A arbitration or
  Option B court action, chosen at signing). The model assumes such a body
  is constituted before any dispute, is reachable, and acts when seized of
  an entitled claim. If it never acts, `halted` is unreachable and the model
  shows the remedy failing in exactly that way; constituting the third party
  in advance (the Stillwater pattern) is practice, not proof.
- L4 (cure periods are steps, not durations): §10.3's 30–60 day cure period
  is modelled as transitions, not as time. The model proves ordering claims
  (what must happen before what), never timing claims.
- L5 (the seat's authority in the world is judgment): the model checks that
  the community seat exists in the record and what the ladder lets its
  holder set in motion. Whether a real committee wields real authority is
  outside the model.
- L6 (draw conditions are derived, per instrument): Stage 1 took draw-due
  as an input (`Case.drawDue`). The Stage 2 layer derives §5.8's clock
  rule (`drawDuePayment`) and §11.6's four triggers (`drawDueDecom`)
  separately, as classifications. The facts they classify — days unpaid,
  cessation, insolvency, plan delivery and its stated restart date —
  remain state. Stage 1's machine still has a single draw step fed by one
  flag; `caseOf` feeds it the disjunction of the two derived predicates,
  matching the breadth of Stage 1's input. Splitting the draw
  *transition* per instrument was audit shortlist item 4 — discharged at
  Stage 2, item 4: the split exists as the `Step2` machine, and the
  bridge theorems state exactly where Stage 1's single draw was
  over-gated (see L19).
- L7 (§10.7 provisional relief is not a transition): a court may grant
  emergency or provisional relief at any time under §10.7, but such relief
  neither cures a breach nor discontinues operations, so it does not change
  the ladder phase and is not modelled. The Arbiter's only modelled action
  is the discontinuance decision of §10.5(b) reached via §13.4/§13.5.
- L8 (NAACP enforceable-limits simplification): against the six-feature
  comparison this file encodes, the NAACP template's enforceable limits
  score "PARTIAL-YES" — the enforceable
  machinery (binding limits, escalating penalties, clawbacks, independent
  audits) is present, but many Article 4 limit *values* are deferred to
  tables completed after a due-diligence phase. This model's predicate asks
  whether enforceable-limit machinery is present; limit values are outside
  the model entirely. The field is therefore `true`, and the deferral is
  recorded here rather than modelled.
- L9 (NAACP monitoring simplification): the NAACP template provides
  independent annual audits and a public dashboard, but its companion CAB
  charter states the board "is not a law enforcement or auditing body", and
  it has no standing monitor, selected by the community, verifying operating
  limits (contrast Article 8 of the GNA template). This model's
  `independentMonitoring` predicate is that standing-monitor function, so
  the field is `false`; the audit provision is recorded here, not modelled.
- L10 (curability — discharged at Stage 2, item 1): Stage 1 took
  `Case.curable` as an input because §10.4 makes curability
  history-dependent (§10.4(d)). The Stage 2 layer derives it: `noCure`
  implements §10.4's enumerated categories over the state (including the
  third-repeat rule, from `priorNoticedSameSection`), and `caseOf`
  computes curability as material-and-not-no-cure. Nothing in the model
  now takes curability as an input. This entry is retained so the
  discharged assumption stays visible; the state the derivation consumes
  is described at L13.
- L11 (payment state tracks the longest-unpaid amount): §§5.8 and 10.1(b)
  are existential over amounts — *any* amount due and unpaid for the
  stated days. `FacilityState.payDue` / `payDays` record the
  longest-unpaid due amount, which determines both predicates; no
  per-amount ledger is modelled.
- L12 (the §10.1(a) percentage is a carried parameter): the single-day
  materiality threshold in §10.1(a) is bracketed in the template — a
  number the adopting parties fill in. The model carries the executed
  agreement's value as `FacilityState.pctThreshold` so the derivation is
  checkable; the examples instantiate it at 10 and say so. The model
  certifies the comparison, not the choice of number.
- L13 (the state is a snapshot; the model does not run the clocks): the
  counting fields (consecutive exceedances, days-in-30 counts, cessation
  days, the trailing-12-month repeat count) are supplied as current
  state. The model classifies a snapshot; it does not model the passage
  of days, the ageing of breaches out of their windows, or the
  measurement process that produces monitored values (L4 applied to the
  derived layer). Overlapping fact fields are recorded independently —
  e.g. a §11.6(d) replacement failure is also a §10.1(c) security
  failure — and the model derives from each field what its own
  subsection consults, without enforcing cross-field coherence.
- L14 (§11.6(a)'s "later" — discharged at the 2026-12-20 reconciliation
  fold, candidate 1): §11.6(a) defeated the cessation draw trigger with
  a restart plan "stating a restart date not more than [180] days
  later" — later than what, the text did not say, and this model
  originally measured from delivery of the plan, the reading most
  favourable to the Operator. The template text now fixes the anchor:
  the restart date must be not more than [180] days after the date
  operations ceased. `restartInDays` is accordingly the days from the
  start of the cessation to the restart date the plan states, and the
  derived-layer examples are stated on that anchor. This entry is
  retained so the discharged ambiguity stays visible.
- L15 (§12.4's release is four conditions, one of them the act itself):
  §12.4 keeps the transferor liable unless the Community Party signs a
  release and three conditions hold (assumption delivered, security in
  place in full, no uncured Material Breach). The model states all four
  as conjuncts of the release step, so each near-miss is a theorem. The
  related satisfaction language — §11.8's replacement accepted "in
  writing to the satisfaction of the Community Party" — is modelled as
  an acceptance fact set by a Community Party step; satisfaction itself
  is judgment, not derived (the L1 pattern, one level down).
- L16 (coverage is state; estimates are not verified): §§11.2–11.8 are
  modelled with the secured amount (§11.3's estimate) carried as state
  and the posting/acceptance facts as state. The model proves coverage
  never gaps and the ratchet's actor restriction; it does not and cannot
  check that an estimate is adequate — that is engineering judgment the
  document assigns to the §11.3 estimate process. §11.2's "not less than
  30 days before commencement" is the meaning of the posting-timeliness
  fact, in the snapshot style of L13.
- L17 (governance: one allocation rule, two bodies): §§3.2 and 4.2 give
  the Oversight Committee and the Community Funds Board the same
  allocation rule — a Community Member majority — and the model proves
  the invariant for a seat plan, generically. Both sections also state
  the same allocation in figures: [7] seats, 4 Community Members,
  2 Operator members, 1 Municipal member (§§3.2, 4.2), and the model
  instantiates that one plan for both bodies (`bodyPlan`,
  `body_majority` below). One asymmetry formerly recorded here has been
  resolved by the text: §4.2(c) gained §3.2(c)'s conversion machinery —
  the declines-or-[60]-days trigger and the §3.3 selection route — in
  the 2026-12-20 reconciliation fold (candidate 5), so the Board's
  unappointed municipal seat now converts on the same terms as the
  Committee's. The remaining asymmetry: §4.1's
  universality (any body spending Community Fund money is subject to
  Article 4) is true in this model by construction — the
  only fund-spending transition is the package's own disbursement step —
  so the model cannot exhibit an unsubjected spending body; whether the
  document's other provisions could create one is a drafting question
  for the text, which is why §4.1 exists as a clause.
- L18 (amounts are not tracked): draw caps (§5.8's draw is of the amount
  due; §11.6's is capped at the §11.1 work cost), installment amounts,
  and fund balances are magnitudes, and the model tracks none of them.
  What it tracks is due-ness, drawn-ness, coverage, and the paid-in
  invariance of §5.5(b). A draw larger than its cap is a fact pattern
  this model cannot express; the caps live in the text.
- L19 (Stage 1's draw was over-gated; the correction is bridged, not
  silent): Stage 1's `Step` is preserved verbatim and its theorems stand
  as stated over `Case` inputs. `Step2` is the corrected machine. The
  bridges locate the difference exactly: a §11.6 draw in `Step2` is a
  Stage 1 draw without remainder, while a §5.8 draw is a Stage 1 draw
  only under the hypothesis that decommissioning security also exists —
  the hypothesis Stage 1's single step smuggled in. Where it fails,
  Stage 1 has no draw and `Step2` does (`pay_draw_fires_without_decom_
  security`); §5.8 is the text's authority for the correction.
- L20 (monitor coverage is derived; the flag is re-scoped, not
  recomputed): item 5 models Article 8's verifier assignment as a
  definition and proves §8.1's coverage property of it. The `Agreement`
  record's `independentMonitoring` field remains an input — the record
  predates the assignment model — but for the GNA instance the field is
  now justified by the derived fact (`gna_monitoring_justified`) rather
  than merely asserted. The limit set is the modelled Article 7 set,
  including the optional §7.6; a template without §7.6 has the
  four-element set and the same proof shape. The NAACP instance has no
  Article 8 assignment in this model (see L9).
- L21 (selection protocol: distinctness and the strike's ground):
  §8.2.2's firms are modelled as identifiers on a list, and the
  no-surviving-strike theorem assumes the list is duplicate-free — the
  model's reading of "a list of not fewer than three qualified firms".
  The strike's stated ground (a conflict of interest, in writing) is
  not verified by the protocol model: the document requires the ground
  be stated, it does not adjudicate it, so neither does the model. The
  Operator's inability to dismiss the Monitor is represented by the
  protocol having no such input at all — by construction, as with L17's
  universality.
- L22 (§10.9 lender notice, cure, and step-in — adopted 2026-12-20,
  NOT modelled): the optional §10.9 gives a Lender Notice Party copies
  of breach notices, a bounded additional cure window, and a step-in
  right, inside a [90]-day hard outer limit on deferring the remedies
  in §10.5(a)–(b). This model's ladder has no lender actor and no such
  window: the entitlement and halt theorems are stated for the
  agreement as if §10.9 were deleted, which is the template's default.
  Where §10.9 is included, commencement of §10.5(a)–(b) proceedings
  for a breach can be deferred within that limit; nothing in this
  model represents the deferral.
- L23 (§7.2.6 tiered drought step-down — adopted 2026-12-20, NOT
  modelled): §7.2.6 makes the §7.2.1 water cap state-contingent —
  stepped down in tiers keyed to the severity stage of a drought
  declaration issued by an external authority. This model consumes
  §7.2.5 exceedance counts as state (`waterDaysIn30`; see L13) and
  does not represent which cap was in effect on any given day, so a
  stepped-down day and an ordinary day are indistinguishable here.
- L24 (§8.3.4's sampling scope is the two named channels; energy
  flipped out at the 2026-12-20 second review): §8.3.4 lets the
  Oversight Committee's members or designated samplers "collect their
  own samples and take their own measurements (including sound
  readings and water samples at the points in Exhibit B)". The text
  names sound and water and nothing else, so `samplingCovers` is
  exactly noise and water. An earlier version of this model also
  carried energy, on the section's general "their own measurements"
  phrase; that was a reading, not text, and it was withdrawn so the
  published model's claims stay anchored to what the section names.
  The energy limit's verification rests on the Independent
  Verifier's metering and report review (§§8.2.1(b), 8.3.1–8.3.3) —
  one independent channel, not two — and `two_channels` is stated
  over the narrower set. If the template's §8.3.4 is ever amended to
  name energy measurements expressly, restoring energy here is a
  one-line change; until then the broader reading is not claimed.
- L25 (the generator verifier assignment rests on §8.1's blanket
  rule): no provision names a verifier for the §7.4 generator
  operating windows the way §§7.1.4 and 8.2.1 name the Independent
  Acoustician and the Independent Verifier. What the text gives is
  access and reporting: generator operating logs the Monitor and the
  Committee may inspect (§8.3.3) and quarterly reporting (§8.4.1(c)),
  under §8.1's blanket rule that "No obligation in Article 7 is
  monitored solely by the Operator" and every Article 7 limit "is
  verified by measurement conducted, audited, or checked by a party
  other than the Operator". The assignment `verifier .generator =
  .independentLab` encodes that blanket rule, and `coverage_all`
  for generator is exactly as strong as §8.1 read at face value. If
  §8.1 is read narrowly — as a summary of the named assignments
  rather than a rule in its own right — the generator entry is the
  first place the model would overstate the text.
- L26 (the traffic verifier assignment is Operator reporting under
  §8.1/§8.3.3 checking): §7.6.3 has the Operator include the daily
  trip counts in the quarterly report under §8.4.1 — the counts are
  Operator-reported, taken by the method stated in Exhibit B. The
  assignment `verifier .traffic = .independentLab` does not claim a
  named independent counter; it encodes §8.1's blanket rule (see
  L25) together with the Monitor's §8.3.3 checking access, i.e. that
  the Operator's counts are audited or checked by a party other than
  the Operator rather than taken on trust. Read §8.1 narrowly and
  this entry, like L25's, overstates the text; the two are the soft
  spots in `coverage_all`, and they are recorded here rather than
  left in comments.
- L27 (§10.3's catch-all sentence — the 30 days IS the cure period;
  modelled as a step, per L4): §10.3's last sentence provides that
  for a Material Breach under §10.1(i), "the [30]-day period stated
  in that subsection is the Cure Period, and no additional cure
  period applies" — the catch-all's own 30 days does double duty,
  and there is no second cure window after it. The model does not
  represent that identity: a catch-all case runs through the generic
  `curePeriod` phase like any other curable breach, under L4's
  steps-not-durations abstraction. The ordering claims are
  unaffected — notice, then the cure phase, then entitlement — but
  no theorem here distinguishes the catch-all's single fused period
  from an ordinary breach's separate one, and the text's "no
  additional cure period" is a timing fact this model cannot state.

This file contains no `sorry` and no `admit`; `check.sh` verifies both the
build and that mechanically.
-/

/-- The three actors who can take a step in the enforcement ladder.
`arbiter` is the court or arbitral tribunal of §§10.5, 13.4 (see L3). -/
inductive Actor where
  | community
  | operator
  | arbiter
deriving DecidableEq, Repr

/-- Facility owners. Two values suffice: successor invariance is the claim
that changing this field changes nothing else. -/
inductive Owner where
  | firstOwner
  | secondOwner
deriving DecidableEq, Repr

/-- An agreement, reduced to the six enforcement features this stage models.
Each field is a decidable predicate over the agreement's text:
- `communitySeat`: a community oversight body with a community majority and
  powers the operator cannot remove (GNA Article 3; NAACP Community Advisory
  Board / Community Benefit Fund board).
- `enforceableLimits`: operating limits stated as obligations with remedies,
  not aspirations (GNA Article 7 with Article 10; see L8 for the NAACP).
- `discontinuance`: an operative clause letting the community seek
  discontinuance of operations after an uncured Material Breach
  (GNA §10.5(b)). A one-line statement that violations "trigger suspension
  of permits or termination of tax incentives" (NAACP §5.4) does not
  satisfy this predicate: it names no discontinuance remedy (see L2).
- `decomSecurity`: financial security for decommissioning and site
  restoration — bond, escrow, or letter of credit — posted as a condition
  of operating (GNA Article 11).
- `successorBinding`: the agreement binds successors and assigns, with
  assumption as a condition of transfer (GNA Article 12; NAACP Article II).
- `independentMonitoring`: a standing monitor, selected by the community
  side, verifying operating limits (GNA Article 8; see L9 for the NAACP). -/
structure Agreement where
  owner : Owner
  communitySeat : Bool
  enforceableLimits : Bool
  discontinuance : Bool
  decomSecurity : Bool
  successorBinding : Bool
  independentMonitoring : Bool
deriving DecidableEq, Repr

/-- All six features at once. -/
def allSix (a : Agreement) : Bool :=
  a.communitySeat && a.enforceableLimits && a.discontinuance &&
  a.decomSecurity && a.successorBinding && a.independentMonitoring

/-- The published Aptesco Perspectas GNA template, as an instance.
Article 3 (seat), Article 7 + Article 10 (enforceable limits), §10.5(b)
(discontinuance), Article 11 (decommissioning security), Article 12
(successors), Article 8 (independent monitoring): all six hold. -/
def gnaTemplate : Agreement where
  owner := .firstOwner
  communitySeat := true
  enforceableLimits := true
  discontinuance := true
  decomSecurity := true
  successorBinding := true
  independentMonitoring := true

/-- The NAACP CBA Template for Data Centers (2026), scored here against
the same six features: seat YES, successor binding YES,
enforceable limits PARTIAL-YES (modelled `true`, see L8), discontinuance
NO (§5.4 is one line, no operative clause), decommissioning security NO,
independent monitoring NO under this model's predicate (see L9). -/
def naacpTemplate : Agreement where
  owner := .firstOwner
  communitySeat := true
  enforceableLimits := true
  discontinuance := false
  decomSecurity := false
  successorBinding := true
  independentMonitoring := false

/-- The GNA template satisfies all six features. -/
theorem gna_all_six : allSix gnaTemplate = true := rfl

/-- The NAACP template satisfies exactly this subset: the seat, the
enforceable-limit machinery, and successor binding hold; the discontinuance
remedy, the decommissioning security, and independent monitoring (as this
model defines it) fail — so not all six. -/
theorem naacp_features :
    naacpTemplate.communitySeat = true ∧
    naacpTemplate.enforceableLimits = true ∧
    naacpTemplate.successorBinding = true ∧
    naacpTemplate.discontinuance = false ∧
    naacpTemplate.decomSecurity = false ∧
    naacpTemplate.independentMonitoring = false ∧
    allSix naacpTemplate = false :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- The two remedy fields of an agreement — the only fields the enforcement
machine below reads. Successor invariance is stated over this projection. -/
structure Remedies where
  discontinuance : Bool
  decomSecurity : Bool
deriving DecidableEq, Repr

/-- The remedy projection of an agreement. -/
def remedies (a : Agreement) : Remedies :=
  ⟨a.discontinuance, a.decomSecurity⟩

/-- The facts of a single enforcement case, taken as inputs (see L1, L6,
L10): whether the breach is a Material Breach, whether it is subject to
cure, and whether a security-draw condition (§11.6 / §5.8) holds. -/
structure Case where
  material : Bool
  curable : Bool
  drawDue : Bool
deriving DecidableEq, Repr

/-- The phases of the Article 10 ladder.
- `operating`: no live breach.
- `noticed`: a Material Breach has been noticed under §10.2 (including by an
  Oversight Committee finding under §3.8(d)).
- `curePeriod`: the §10.3 cure period is running.
- `entitled`: the breach is uncured (cure period expired, or the breach is
  one §10.4 makes incurable) and the §10.5 remedies are available.
- `halted`: operations have been discontinued by order of the Arbiter under
  §10.5(b), reached directly per §13.5(a). -/
inductive Phase where
  | operating
  | noticed
  | curePeriod
  | entitled
  | halted
deriving DecidableEq, Repr

/-- A machine configuration: the ladder phase, and whether the
decommissioning security has been drawn. The draw is a flag, not a phase:
remedies are cumulative (§10.8), and a draw neither cures nor halts. -/
structure Config where
  phase : Phase
  drawn : Bool
deriving DecidableEq, Repr

/-- Where every run starts: operating, security posted and undrawn. -/
def startConfig : Config := ⟨.operating, false⟩

/-- One actor-labelled step of the enforcement machine, parameterised by
the agreement's remedies `r` and the case facts `k`. Each constructor is a
rung of the template's actual ladder.

Expiry of the cure period (`cureExpires`) is labelled `community` because
entitlement under §10.5 accrues to the Community Party automatically when
the period runs out uncured; no third party is involved (see L4). -/
inductive Step (r : Remedies) (k : Case) : Config → Actor → Config → Prop where
  /-- The Operator commits a Material Breach (§10.1); notice under §10.2
  puts the ladder in `noticed`. Non-material breaches never enter the
  Article 10 ladder (see L1). -/
  | breachOccurs {d : Bool} (hm : k.material = true) :
      Step r k ⟨.operating, d⟩ .operator ⟨.noticed, d⟩
  /-- Notice starts the §10.3 cure period, for a breach subject to cure. -/
  | noticeStartsCure {d : Bool} (hc : k.curable = true) :
      Step r k ⟨.noticed, d⟩ .community ⟨.curePeriod, d⟩
  /-- A §10.4 breach (no cure period) moves directly from notice to
  entitlement: "the Community Party may exercise the remedies in
  Section 10.5 immediately upon notice". -/
  | noCureEntitled {d : Bool} (hc : k.curable = false) :
      Step r k ⟨.noticed, d⟩ .community ⟨.entitled, d⟩
  /-- The Operator cures within the period (§10.3): back to operating. -/
  | cureSucceeds {d : Bool} :
      Step r k ⟨.curePeriod, d⟩ .operator ⟨.operating, d⟩
  /-- The cure period expires with the breach uncured: the Community Party
  is entitled to the §10.5 remedies. -/
  | cureExpires {d : Bool} :
      Step r k ⟨.curePeriod, d⟩ .community ⟨.entitled, d⟩
  /-- The Arbiter orders discontinuance of operations (§10.5(b), with the
  Operator's consent to such an order recorded in §10.6). This is the only
  step that reaches `halted`, the only step labelled `arbiter`, and it
  exists only if the agreement has an operative discontinuance clause. -/
  | arbiterHalts {d : Bool} (hd : r.discontinuance = true) :
      Step r k ⟨.entitled, d⟩ .arbiter ⟨.halted, d⟩
  /-- The Community Party draws on the Decommissioning Security (§11.6; for
  monetary amounts, §10.5(c)–(d) and §5.8). The draw arises on its own
  terms — §10.5(c): "not conditioned on the notice or cure procedures of
  this Article" — so it is available from any phase, changes no phase, and
  is labelled `community`: the money rung is self-executing. It exists
  only if the agreement actually requires the security. -/
  | drawSecurity {p : Phase} (hs : r.decomSecurity = true) (hk : k.drawDue = true) :
      Step r k ⟨p, false⟩ .community ⟨p, true⟩

/-- Reachability from `startConfig` using only steps whose actor satisfies
`allowed`. The headline theorems are stated by choosing `allowed`: all
actors (`fun _ => True`), or no Arbiter (`fun a => a ≠ .arbiter`) — the
arbiter-free fragment is the formal content of "no third party acted". -/
inductive ReachableBy (r : Remedies) (k : Case) (allowed : Actor → Prop) :
    Config → Prop where
  | start : ReachableBy r k allowed startConfig
  | step {c₁ c₂ : Config} {a : Actor} (h : ReachableBy r k allowed c₁)
      (ha : allowed a) (hs : Step r k c₁ a c₂) : ReachableBy r k allowed c₂

/-- A standard case: a material, curable breach, with a draw condition
holding. -/
def stdCase : Case := ⟨true, true, true⟩

/-- A §10.4 case: a material breach not subject to cure. -/
def noCureCase : Case := ⟨true, false, false⟩

/-! Non-vacuity: one firing example per branch of the ladder. These are
evaluations by construction (explicit step sequences), labelled as such;
the universal claims are the theorems below. -/

/-- The cure branch fires: breach → notice → cure period → cured, back to
operating. -/
theorem cure_branch_fires :
    ReachableBy (remedies gnaTemplate) stdCase (fun _ => True)
      ⟨.operating, false⟩ :=
  .step (.step (.step .start trivial (.breachOccurs rfl)) trivial
    (.noticeStartsCure rfl)) trivial .cureSucceeds

/-- The entitlement branch fires, and needs no Arbiter: breach → notice →
cure period → expiry, entitled. -/
theorem entitlement_branch_fires :
    ReachableBy (remedies gnaTemplate) stdCase (fun a => a ≠ .arbiter)
      ⟨.entitled, false⟩ :=
  .step (.step (.step .start (by decide) (.breachOccurs rfl)) (by decide)
    (.noticeStartsCure rfl)) (by decide) .cureExpires

/-- The §10.4 branch fires: a breach not subject to cure goes from notice
straight to entitlement, again with no Arbiter. -/
theorem no_cure_branch_fires :
    ReachableBy (remedies gnaTemplate) noCureCase (fun a => a ≠ .arbiter)
      ⟨.entitled, false⟩ :=
  .step (.step .start (by decide) (.breachOccurs rfl)) (by decide)
    (.noCureEntitled rfl)

/-- The halt branch fires — with the Arbiter acting: entitled → halted. -/
theorem halt_branch_fires :
    ReachableBy (remedies gnaTemplate) stdCase (fun _ => True)
      ⟨.halted, false⟩ :=
  .step (.step (.step (.step .start trivial (.breachOccurs rfl)) trivial
    (.noticeStartsCure rfl)) trivial .cureExpires) trivial (.arbiterHalts rfl)

/-- The security-draw branch fires, with no Arbiter and no ladder steps at
all: the draw is available from `operating` itself. -/
theorem draw_branch_fires :
    ReachableBy (remedies gnaTemplate) stdCase (fun a => a ≠ .arbiter)
      ⟨.operating, true⟩ :=
  .step .start (by decide) (.drawSecurity rfl rfl)

/-! ## Headline theorems -/

/-- The one-step analysis everything else rests on: a step that starts
outside `halted` either stays outside `halted`, or it is the Arbiter's
discontinuance step under an agreement that has the clause. Reading the
constructors: `breachOccurs`, `noticeStartsCure`, `noCureEntitled`,
`cureSucceeds` and `cureExpires` land in `noticed`, `curePeriod`,
`entitled` or `operating`; `drawSecurity` preserves the phase; only
`arbiterHalts` lands in `halted`. -/
theorem step_phase {r : Remedies} {k : Case} {c₁ c₂ : Config} {a : Actor}
    (hs : Step r k c₁ a c₂) (h : c₁.phase ≠ .halted) :
    c₂.phase ≠ .halted ∨ (a = .arbiter ∧ r.discontinuance = true) := by
  cases hs with
  | breachOccurs => exact Or.inl (by simp)
  | noticeStartsCure => exact Or.inl (by simp)
  | noCureEntitled => exact Or.inl (by simp)
  | cureSucceeds => exact Or.inl (by simp)
  | cureExpires => exact Or.inl (by simp)
  | arbiterHalts hd => exact Or.inr ⟨rfl, hd⟩
  | drawSecurity => exact Or.inl h

/-- **The suggestion-box theorem.** If the agreement has no operative
discontinuance clause, `halted` is unreachable from `operating` under any
sequence of actions by any actors. Oversight, notice and cure machinery
can all fire; none of it can force a state change in operations. This is
the model's form of the template's founding claim: a community seat
without the discontinuance remedy is a suggestion box. -/
theorem suggestion_box {a : Agreement} (ha : a.discontinuance = false)
    {k : Case} {allowed : Actor → Prop} {cfg : Config}
    (h : ReachableBy (remedies a) k allowed cfg) : cfg.phase ≠ .halted := by
  induction h with
  | start => decide
  | step _ _ hstep ih =>
    rcases step_phase hstep ih with hne | ⟨_, hd⟩
    · exact hne
    · have hd' : a.discontinuance = true := hd
      rw [ha] at hd'
      exact Bool.noConfusion hd'

/-- The NAACP template, concretely: under its remedy fields, `halted` is
unreachable in any case, for any actors. (Its §5.4 line about suspending
permits and tax incentives is a different, lesser remedy — see L2 — not a
discontinuance clause this predicate recognises.) -/
theorem naacp_cannot_halt {k : Case} {allowed : Actor → Prop} {cfg : Config}
    (h : ReachableBy (remedies naacpTemplate) k allowed cfg) :
    cfg.phase ≠ .halted :=
  suggestion_box rfl h

/-- **Arbiter necessity.** In the full model, no arbiter-free sequence of
actions reaches `halted`: every path from `operating` to `halted` contains
an Arbiter action. The community can reach entitlement on the non-Arbiter
steps alone (`entitlement_branch_fires`, `no_cure_branch_fires`), but it
cannot execute the shutdown — execution is the third party's step
(§10.5(b) via §13.5(a); see L3). -/
theorem arbiter_necessity {r : Remedies} {k : Case} {cfg : Config}
    (h : ReachableBy r k (fun a => a ≠ .arbiter) cfg) :
    cfg.phase ≠ .halted := by
  induction h with
  | start => decide
  | step _ ha hstep ih =>
    rcases step_phase hstep ih with hne | ⟨hactor, _⟩
    · exact hne
    · exact absurd hactor ha

/-- **The draw is the community's own step.** The only step that changes
the `drawn` flag is `drawSecurity`, and it is labelled `community`. The
money rung needs no Arbiter — the asymmetry with `arbiter_necessity` is
the model's form of §10.5(c): the draw "is not conditioned on the notice
or cure procedures of this Article", and §11.6 gives it its own triggers. -/
theorem draw_is_community {r : Remedies} {k : Case} {c₁ c₂ : Config}
    {a : Actor} (hs : Step r k c₁ a c₂) (h₀ : c₁.drawn = false)
    (h₁ : c₂.drawn = true) : a = .community := by
  cases hs with
  | drawSecurity => rfl
  | noticeStartsCure => rfl
  | noCureEntitled => rfl
  | cureExpires => rfl
  | breachOccurs => rw [h₀] at h₁; exact Bool.noConfusion h₁
  | cureSucceeds => rw [h₀] at h₁; exact Bool.noConfusion h₁
  | arbiterHalts => rw [h₀] at h₁; exact Bool.noConfusion h₁

/-! ## Successor invariance (Article 12) -/

/-- A Transfer of the Facility to a new owner (Article 12). The prose makes
the obligations attach to the Facility, not the owner: assumption is a
closing condition (§12.2), the transferor is not released without the
Community Party's written release (§12.4), and the security survives
(§11.8). In the model a transfer changes only the `owner` field. -/
def transfer (a : Agreement) (o : Owner) : Agreement := { a with owner := o }

/-- Every feature predicate, the all-six conjunction, and the remedy
projection are unchanged by a transfer: they are functions of the
agreement, not of the owner. -/
theorem transfer_features (a : Agreement) (o : Owner) :
    (transfer a o).communitySeat = a.communitySeat ∧
    (transfer a o).enforceableLimits = a.enforceableLimits ∧
    (transfer a o).discontinuance = a.discontinuance ∧
    (transfer a o).decomSecurity = a.decomSecurity ∧
    (transfer a o).successorBinding = a.successorBinding ∧
    (transfer a o).independentMonitoring = a.independentMonitoring ∧
    allSix (transfer a o) = allSix a ∧
    remedies (transfer a o) = remedies a :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- The reachable-state set is unchanged by a transfer: the machine reads
the agreement only through `remedies`, and `transfer` preserves it, so
the two reachability relations are the same relation. -/
theorem transfer_reachable {a : Agreement} {o : Owner} {k : Case}
    {allowed : Actor → Prop} {cfg : Config} :
    ReachableBy (remedies (transfer a o)) k allowed cfg ↔
      ReachableBy (remedies a) k allowed cfg :=
  Iff.rfl

/-- The transfer is not vacuous: the owner really does change, while the
features do not. -/
example : (transfer gnaTemplate .secondOwner).owner = .secondOwner ∧
    allSix (transfer gnaTemplate .secondOwner) = true :=
  ⟨rfl, rfl⟩

/-- And the ladder still runs under the new owner: the halt sequence of
`halt_branch_fires` typechecks verbatim against the transferred agreement,
because the reachable set is literally unchanged. -/
example : ReachableBy (remedies (transfer gnaTemplate .secondOwner)) stdCase
    (fun _ => True) ⟨.halted, false⟩ :=
  halt_branch_fires

/-! ## Stage 2, item 1 — derived classifications

Stage 1's machine consumes a `Case`: materiality, curability and draw-due
handed in as inputs. The coverage audit (shortlist item 1) found that
§§10.1, 10.4, 5.8 and 11.6 *define* those classifications for most cases.
This section derives them from a facility-state record. What the document
does not define is isolated in the `Judgment` record below, so a reader
can see exactly what judgment remains. Monitored values and day counts are
facts in the state record; the model derives the classification *of* those
facts and does not verify the facts themselves (see L13). -/

/-- The judgment residue: everything §10.1 leaves to judgment rather than
definition, isolated in one record.
- `catchAll`: §10.1(i) — some other breach of the Agreement stands uncured
  30 days after written notice identifying it. The subsection's clock is
  mechanical; which breaches the catch-all captures is its open texture.
- `repQualifies`: §10.1(h)'s qualifier — a false representation is a
  Material Breach only if false "in a respect that changes the obligations
  owed to the Community Party". The falsity is a fact
  (`FacilityState.falseRep`); whether it changes the obligations owed is
  the judgment. -/
structure Judgment where
  catchAll : Bool
  repQualifies : Bool
deriving DecidableEq, Repr

/-- No judgment exercised: both residues negative. -/
def noJudgment : Judgment := ⟨false, false⟩

/-- The facility and instrument state the document's classifications
consult. Each field is a fact (a monitored value, a clock reading, an
event flag); the derivations below are the classifications of those facts.
Day counts are `Nat` so that concrete examples are proved by `decide`,
not merely evaluated. -/
structure FacilityState where
  /-- An amount under the Agreement is due and unpaid (§§5.8, 10.1(b)). -/
  payDue : Bool
  /-- Days since the due date of the longest-unpaid due amount (L11). -/
  payDays : Nat
  /-- A failure to post, maintain, increase, replenish or replace any
  required security stands (§10.1(c)). -/
  securityFailure : Bool
  /-- The Decommissioning Security was not posted by the date §11.2
  states (§10.4(b)). A posting miss is also a `securityFailure`; the
  fields are recorded independently (L13). -/
  decomPostingMissed : Bool
  /-- A Transfer was made without the written assumption §12.2 requires
  (§§10.1(d), 10.4(a)). -/
  transferNoAssumption : Bool
  /-- Consecutive days operations have ceased; 0 while operating
  (§§10.1(e), 11.6(a)). -/
  cessationDays : Nat
  /-- The cessation is a permanent cessation (§§5.5, 11.1), as opposed to
  a suspension. -/
  permanentCessation : Bool
  /-- The cessation was caused by an event listed in §14.3 — the fact
  §10.1(e) carves out, via §14.3(d). -/
  cessationFM : Bool
  /-- A written restart plan was delivered within the cessation period
  (§11.6(a)). -/
  restartPlan : Bool
  /-- Days from the start of the cessation to the restart date the
  plan states (§11.6(a); the anchor is the text's own since the
  2026-12-20 reconciliation fold — see L14). -/
  restartInDays : Nat
  /-- Operating equipment has been removed (§10.4(c)). -/
  equipRemoved : Bool
  /-- Utility service to the Facility has been terminated (§10.4(c)). -/
  utilityCut : Bool
  /-- The period §11.1 allows for the decommissioning work has run
  (§§10.1(g), 11.6(b)). -/
  decomPeriodElapsed : Bool
  /-- The §11.1 work is complete (§§10.1(g), 11.6(b)). -/
  decomComplete : Bool
  /-- The Operator is insolvent, has made an assignment for the benefit of
  creditors, or is the subject of a bankruptcy or receivership proceeding
  (§11.6(c)). -/
  insolvent : Bool
  /-- A failure to increase or replace security as §§11.4–11.5 require
  stands (§11.6(d)). -/
  secReplFailure : Bool
  /-- Written notice of that failure has been given (§11.6(d)). -/
  secReplNoticed : Bool
  /-- Days since that written notice (§11.6(d)). -/
  secReplDays : Nat
  /-- A representation in the Agreement, or in a §12.2 assumption, is
  false (§10.1(h)). The qualifier is `Judgment.repQualifies`. -/
  falseRep : Bool
  /-- Current run of consecutive noise exceedances at the same
  Measurement Point (§7.1.5). -/
  noiseConsecExceed : Nat
  /-- Days above the water cap in the current 30-day period (§7.2.5). -/
  waterDaysIn30 : Nat
  /-- Consecutive measurement periods with a clean-energy shortfall
  (§7.3.4). -/
  energyConsecShortfall : Nat
  /-- Days in the current 30-day period on which any other Operating
  Limit was not complied with (§10.1(a), second clause). -/
  otherDaysIn30 : Nat
  /-- The largest single-day exceedance of an Operating Limit, as a
  percentage of the limit (§10.1(a), second clause). -/
  singleDayPct : Nat
  /-- The executed agreement's §10.1(a) percentage threshold — bracketed
  in the template, carried here as a parameter (L12). -/
  pctThreshold : Nat
  /-- Prior noticed Material Breaches of the same section as the breach
  at hand, within the trailing 12 months (§10.4(d)). -/
  priorNoticedSameSection : Nat
deriving DecidableEq, Repr

/-- The quiet state: nothing due, nothing failed, nothing counted. -/
def blankState : FacilityState where
  payDue := false
  payDays := 0
  securityFailure := false
  decomPostingMissed := false
  transferNoAssumption := false
  cessationDays := 0
  permanentCessation := false
  cessationFM := false
  restartPlan := false
  restartInDays := 0
  equipRemoved := false
  utilityCut := false
  decomPeriodElapsed := false
  decomComplete := false
  insolvent := false
  secReplFailure := false
  secReplNoticed := false
  secReplDays := 0
  falseRep := false
  noiseConsecExceed := 0
  waterDaysIn30 := 0
  energyConsecShortfall := 0
  otherDaysIn30 := 0
  singleDayPct := 0
  pctThreshold := 0
  priorNoticedSameSection := 0

/-! ### The derived predicates -/

/-- §10.1(a), first clause, noise: a second consecutive exceedance at the
same Measurement Point is a Material Breach (§7.1.5). -/
def matAnoise (s : FacilityState) : Bool := decide (s.noiseConsecExceed ≥ 2)

/-- §10.1(a), first clause, water: above the cap on 3 or more days in any
30-day period (§7.2.5). -/
def matAwater (s : FacilityState) : Bool := decide (s.waterDaysIn30 ≥ 3)

/-- §10.1(a), first clause, energy: a shortfall in 2 consecutive
measurement periods (§7.3.4). -/
def matAenergy (s : FacilityState) : Bool :=
  decide (s.energyConsecShortfall ≥ 2)

/-- §10.1(a) as a whole: the three declared manners above, or any other
Operating Limit not complied with on 3 or more days in any 30-day period,
or exceeded by more than the agreement's percentage on a single day. -/
def matA (s : FacilityState) : Bool :=
  matAnoise s || matAwater s || matAenergy s ||
  decide (s.otherDaysIn30 ≥ 3) || decide (s.singleDayPct > s.pctThreshold)

/-- §10.1(b): failure to pay any amount due within 30 days after its due
date. (The §5.8 draw arises earlier, at 10 days, on its own terms.) -/
def matB (s : FacilityState) : Bool := s.payDue && decide (s.payDays ≥ 30)

/-- §10.1(c): failure to post, maintain, increase, replenish or replace
any required security. Since the 2026-12-20 reconciliation fold
(candidate 3) the clause also names the §11.2 posting deadline
expressly, so a posting miss reaches this category by the text's own
words, not — as when this layer was built — by inference from the
general phrase. -/
def matC (s : FacilityState) : Bool := s.securityFailure

/-- §10.1(d): a Transfer made without the §12.2 written assumption. -/
def matD (s : FacilityState) : Bool := s.transferNoAssumption

/-- §10.1(e): cessation of operations for 90 or more consecutive days,
other than a cessation caused by a §14.3 event (the carve-out §14.3(d)
points back to). -/
def matE (s : FacilityState) : Bool :=
  decide (s.cessationDays ≥ 90) && !s.cessationFM

/-- Abandonment, on §10.4(c)'s definition: cessation of operations
combined with removal of operating equipment or termination of utility
service. It is a §10.4 no-cure category, and since the 2026-12-20
reconciliation fold (candidate 2) it is also §10.1(f), a defined
Material Breach category in the definitional article itself — it is
not §10.1(e), which needs 90 days. -/
def abandoned (s : FacilityState) : Bool :=
  decide (s.cessationDays ≥ 1) && (s.equipRemoved || s.utilityCut)

/-- §10.1(f): abandonment of the Facility, as `abandoned` defines it. -/
def matF (s : FacilityState) : Bool := abandoned s

/-- The §11.1 work is overdue: a permanent cessation has occurred, the
period §11.1 states has run, and the work is not complete. Shared by
§10.1(g) and the §11.6(b) draw trigger. The text stated the same
condition in full in both articles until the 2026-12-20 reconciliation
fold (candidate 4): §11.6(b) now cross-refers to §10.1(g), so the
text, like this model, states the condition once. -/
def decomOverdue (s : FacilityState) : Bool :=
  s.permanentCessation && s.decomPeriodElapsed && !s.decomComplete

/-- §10.1(g): failure to complete decommissioning and site restoration as
§11.1 requires. -/
def matG (s : FacilityState) : Bool := decomOverdue s

/-- Every §10.1 category the document *defines* over state, (a)–(g).
The judgment-fed categories — (h)'s qualifier and (i)'s catch-all —
are not here; they enter through `material`. -/
def definedMaterial (s : FacilityState) : Bool :=
  matA s || matB s || matC s || matD s || matE s || matF s || matG s

/-- **Material Breach, derived** (§10.1): the defined categories, or a
false representation whose falsity changes the obligations owed
(§10.1(h) — fact from state, qualifier from `Judgment`), or the §10.1(i)
catch-all (from `Judgment`). Nothing else is material, and the two
residue theorems below pin that down. -/
def material (s : FacilityState) (j : Judgment) : Bool :=
  definedMaterial s || (s.falseRep && j.repQualifies) || j.catchAll

/-- §10.4: the breach at hand is not subject to cure if it falls in an
enumerated category — (a) a Transfer without the §12.2 assumption;
(b) failure to post the Decommissioning Security by the §11.2 date;
(c) abandonment; (d) it is a *third* Material Breach of the same section
within 12 months, i.e. two prior noticed Material Breaches of that
section stand in the trailing window. This discharges L10. -/
def noCure (s : FacilityState) : Bool :=
  s.transferNoAssumption || s.decomPostingMissed || abandoned s ||
  decide (s.priorNoticedSameSection ≥ 2)

/-- Curability, derived: a Material Breach that is in no §10.4 category
is subject to the §10.3 cure period; anything else is not curable (and a
non-material breach has nothing to cure). -/
def curable (s : FacilityState) (j : Judgment) : Bool :=
  material s j && !noCure s

/-- **The §5.8 draw condition, derived** (Payment Letter of Credit): an
amount due under Article 5, §6.2(c) or §7.3.3 remains unpaid 10 days
after its due date. A pure clock rule (§5.4(a)). -/
def drawDuePayment (s : FacilityState) : Bool :=
  s.payDue && decide (s.payDays ≥ 10)

/-- §11.6(a): operations have ceased for 180 or more consecutive days and
the Operator has not delivered, within that period, a written restart
plan stating a restart date not more than 180 days after the date
operations ceased. The counter-move is part of the trigger: a delivered
plan whose stated restart date is within 180 days of the start of the
cessation defeats it (see L14). -/
def drawTrigA (s : FacilityState) : Bool :=
  decide (s.cessationDays ≥ 180) &&
  !(s.restartPlan && decide (s.restartInDays ≤ 180))

/-- §11.6(d): failure to increase or replace the security as §§11.4–11.5
require, uncured 15 days after written notice. -/
def drawTrigD (s : FacilityState) : Bool :=
  s.secReplFailure && s.secReplNoticed && decide (s.secReplDays ≥ 15)

/-- **The §11.6 draw condition, derived** (Decommissioning Security): any
of the four triggers — (a) long cessation without a qualifying restart
plan; (b) the §11.1 work incomplete after its period (`decomOverdue`);
(c) insolvency; (d) an uncured increase/replacement failure. -/
def drawDueDecom (s : FacilityState) : Bool :=
  drawTrigA s || decomOverdue s || s.insolvent || drawTrigD s

/-- The bridge to Stage 1: the `Case` a facility state and a judgment
derive. Materiality and curability are the derivations above. The
machine's single draw flag is fed the disjunction of the two per-
instrument predicates, matching the breadth of Stage 1's input (see L6);
the per-instrument split of the draw *transition* is shortlist item 4
and is not built here. -/
def caseOf (s : FacilityState) (j : Judgment) : Case where
  material := material s j
  curable := curable s j
  drawDue := drawDuePayment s || drawDueDecom s

/-! ### Worked states

Concrete facility states for the examples below. Each is `blankState`
with the named facts changed; the §10.1(a) percentage examples set
`pctThreshold := 10` (an illustrative value for a bracketed parameter,
see L12). -/

/-- An amount 30 days unpaid: §10.1(b) exactly at its boundary. -/
def unpaid30 : FacilityState := { blankState with payDue := true, payDays := 30 }
/-- An amount 29 days unpaid: one day short of §10.1(b). -/
def unpaid29 : FacilityState := { blankState with payDue := true, payDays := 29 }
/-- An amount 15 days unpaid: drawable under §5.8, not yet material. -/
def unpaid15 : FacilityState := { blankState with payDue := true, payDays := 15 }
/-- An amount 9 days unpaid: not yet drawable under §5.8. -/
def unpaid9 : FacilityState := { blankState with payDue := true, payDays := 9 }
/-- A security failure stands (§10.1(c)). -/
def securityFailed : FacilityState := { blankState with securityFailure := true }
/-- The Decommissioning Security was not posted by the §11.2 date
(§10.4(b)); a posting miss is also a §10.1(c) failure. -/
def postingMissed : FacilityState :=
  { blankState with securityFailure := true, decomPostingMissed := true }
/-- A Transfer without the §12.2 assumption (§§10.1(d), 10.4(a)). -/
def badTransfer : FacilityState := { blankState with transferNoAssumption := true }
/-- Operations ceased 90 days, no §14.3 cause: §10.1(e) at its boundary. -/
def cessation90 : FacilityState := { blankState with cessationDays := 90 }
/-- Operations ceased 89 days: one day short of §10.1(e). -/
def cessation89 : FacilityState := { blankState with cessationDays := 89 }
/-- Operations ceased 120 days, caused by a §14.3 event: the §14.3(d)
carve-out keeps §10.1(e) from firing however long the cessation runs. -/
def fmCessation : FacilityState :=
  { blankState with cessationDays := 120, cessationFM := true }
/-- Operations ceased 180 days, no restart plan: §11.6(a) fires. -/
def cessation180 : FacilityState := { blankState with cessationDays := 180 }
/-- Operations ceased 180 days, but a restart plan delivered within the
period states a restart date exactly 180 days after operations ceased
— the boundary of the window the text now states: §11.6(a) is
defeated. -/
def cessation180Plan : FacilityState :=
  { blankState with cessationDays := 180, restartPlan := true, restartInDays := 180 }
/-- A restart plan whose stated restart date is 200 days after operations
ceased — beyond the window measured from the start of the cessation —
does not defeat §11.6(a). -/
def cessation180FarPlan : FacilityState :=
  { blankState with cessationDays := 180, restartPlan := true, restartInDays := 200 }
/-- Permanent cessation, the §11.1 period run, the work incomplete:
§§10.1(g), 11.6(b). -/
def decomLate : FacilityState :=
  { blankState with permanentCessation := true, decomPeriodElapsed := true }
/-- Insolvency (§11.6(c)). -/
def insolventState : FacilityState := { blankState with insolvent := true }
/-- An increase/replacement failure, noticed, 15 days uncured:
§11.6(d) at its boundary. -/
def secRepl15 : FacilityState :=
  { blankState with secReplFailure := true, secReplNoticed := true, secReplDays := 15 }
/-- The same failure at 14 days: §11.6(d) not yet triggered. -/
def secRepl14 : FacilityState :=
  { blankState with secReplFailure := true, secReplNoticed := true, secReplDays := 14 }
/-- A false representation stands (§10.1(h), before its qualifier). -/
def falseRepState : FacilityState := { blankState with falseRep := true }
/-- Two consecutive noise exceedances at one Measurement Point (§7.1.5). -/
def noiseState : FacilityState := { blankState with noiseConsecExceed := 2 }
/-- Water above the cap on 3 days in the 30-day period (§7.2.5). -/
def waterState : FacilityState := { blankState with waterDaysIn30 := 3 }
/-- Clean-energy shortfalls in 2 consecutive periods (§7.3.4). -/
def energyState : FacilityState := { blankState with energyConsecShortfall := 2 }
/-- Another Operating Limit missed on 3 days in 30 (§10.1(a)). -/
def otherDaysState : FacilityState := { blankState with otherDaysIn30 := 3 }
/-- A single-day exceedance of 11% against an agreement threshold of
10% (§10.1(a), second clause). -/
def pctOverState : FacilityState :=
  { blankState with singleDayPct := 11, pctThreshold := 10 }
/-- A single-day exceedance of exactly the threshold percentage: "more
than" the percentage is required, so this does not fire. -/
def pctAtState : FacilityState :=
  { blankState with singleDayPct := 10, pctThreshold := 10 }
/-- A material breach (30 days unpaid) that is the third noticed Material
Breach of its section within 12 months: §10.4(d). -/
def thirdRepeat : FacilityState :=
  { blankState with payDue := true, payDays := 30, priorNoticedSameSection := 2 }
/-- Abandonment: operations ceased and operating equipment removed
(§10.4(c)) — material and incurable on day 5, long before §10.1(e)'s
90 days. -/
def abandonedState : FacilityState :=
  { blankState with cessationDays := 5, equipRemoved := true }

/-! ### Firing examples — one per defined category

Branch coverage for the derived layer: each §10.1 category the document
defines is shown firing on a concrete state, by `decide`. -/

/-- (a) via §7.1.5: the second consecutive noise exceedance is material. -/
theorem mat_a_noise : material noiseState noJudgment = true := by decide
/-- (a) via §7.2.5: water above the cap on 3 days in 30 is material. -/
theorem mat_a_water : material waterState noJudgment = true := by decide
/-- (a) via §7.3.4: shortfalls in 2 consecutive periods are material. -/
theorem mat_a_energy : material energyState noJudgment = true := by decide
/-- (a), second clause: another limit missed on 3 days in 30 is material. -/
theorem mat_a_days : material otherDaysState noJudgment = true := by decide
/-- (a), second clause: a single-day exceedance beyond the agreement's
percentage is material. -/
theorem mat_a_single_day : material pctOverState noJudgment = true := by decide
/-- (b): an amount unpaid 30 days after its due date is material. -/
theorem mat_b_fires : material unpaid30 noJudgment = true := by decide
/-- (c): a standing security failure is material. -/
theorem mat_c_fires : material securityFailed noJudgment = true := by decide
/-- (d): a Transfer without the §12.2 assumption is material. -/
theorem mat_d_fires : material badTransfer noJudgment = true := by decide
/-- (e): cessation for 90 consecutive days, not §14.3-caused, is material. -/
theorem mat_e_fires : material cessation90 noJudgment = true := by decide
/-- (f): abandonment is material in its own right (§10.1(f), on
§10.4(c)'s definition), without waiting for §10.1(e)'s 90 days. -/
theorem mat_f_fires : material abandonedState noJudgment = true := by decide
/-- (g): §11.1 work incomplete after its period is material. -/
theorem mat_g_fires : material decomLate noJudgment = true := by decide
/-- (h): a false representation is material when the judgment residue
supplies its qualifier — and only then (see `mat_h_needs_qualifier`). -/
theorem mat_h_fires :
    material falseRepState ⟨false, true⟩ = true := by decide
/-- (h) without the qualifier: falsity alone is not material. The
qualifier is a genuine residue, not a formality. -/
theorem mat_h_needs_qualifier :
    material falseRepState noJudgment = false := by decide

/-! ### Near-miss examples — the boundaries bind in both directions -/

/-- 29 days unpaid is not yet a §10.1(b) Material Breach. -/
theorem not_mat_unpaid29 : material unpaid29 noJudgment = false := by decide
/-- 89 days ceased is not yet a §10.1(e) Material Breach. -/
theorem not_mat_cessation89 : material cessation89 noJudgment = false := by decide
/-- A §14.3-caused cessation is not a §10.1(e) Material Breach even at
120 days: the §14.3(d) carve-out, derived. -/
theorem not_mat_fm_cessation : material fmCessation noJudgment = false := by decide
/-- A single-day exceedance of exactly the threshold percentage is not
material: §10.1(a) requires *more than* the percentage. -/
theorem not_mat_pct_at : material pctAtState noJudgment = false := by decide
/-- The quiet state is not material under any reading. -/
theorem not_mat_blank : material blankState noJudgment = false := by decide

/-! ### Curability, derived (§10.4) -/

/-- A first material breach (30 days unpaid, no §10.4 category) is
subject to cure: the derived case says so. -/
theorem first_breach_curable :
    (caseOf unpaid30 noJudgment).curable = true := by decide
/-- §10.4(d): the third noticed Material Breach of the same section
within 12 months is material and not subject to cure — derived from the
repeat counter, discharging L10. -/
theorem third_repeat_incurable :
    (caseOf thirdRepeat noJudgment).material = true ∧
    (caseOf thirdRepeat noJudgment).curable = false := by decide
/-- §10.4(a): a Transfer without the §12.2 assumption is material and
incurable. -/
theorem transfer_incurable :
    (caseOf badTransfer noJudgment).material = true ∧
    (caseOf badTransfer noJudgment).curable = false := by decide
/-- §10.4(b): the missed Decommissioning Security posting is material
(via §10.1(c)) and incurable. -/
theorem posting_incurable :
    (caseOf postingMissed noJudgment).material = true ∧
    (caseOf postingMissed noJudgment).curable = false := by decide
/-- §10.4(c): abandonment is material and incurable. -/
theorem abandonment_incurable :
    (caseOf abandonedState noJudgment).material = true ∧
    (caseOf abandonedState noJudgment).curable = false := by decide

/-! ### Draw conditions, derived (§§5.8, 11.6) -/

/-- The cascade the document states in §5.4 and §10.1(b)'s parenthesis:
at 15 days unpaid the §5.8 draw is already due, while the failure is not
yet a Material Breach. The draw precedes materiality, derived. -/
theorem draw_precedes_materiality :
    drawDuePayment unpaid15 = true ∧
    material unpaid15 noJudgment = false := by decide
/-- At 9 days unpaid the §5.8 draw is not yet due either. -/
theorem draw_pay_not_yet : drawDuePayment unpaid9 = false := by decide
/-- §11.6(a): 180 days ceased with no restart plan makes the
Decommissioning Security drawable. -/
theorem draw_decom_cessation : drawDueDecom cessation180 = true := by decide
/-- §11.6(a)'s counter-move: a delivered restart plan stating a restart
date 180 days after operations ceased defeats the trigger. -/
theorem draw_decom_plan_defeats :
    drawDueDecom cessation180Plan = false := by decide
/-- A plan stating a restart 200 days after operations ceased does not
defeat §11.6(a). -/
theorem draw_decom_far_plan : drawDueDecom cessation180FarPlan = true := by decide
/-- §11.6(b): §11.1 work incomplete after its period makes the security
drawable — the same derived condition as §10.1(g). -/
theorem draw_decom_overdue : drawDueDecom decomLate = true := by decide
/-- §11.6(c): insolvency makes the security drawable. -/
theorem draw_decom_insolvency : drawDueDecom insolventState = true := by decide
/-- §11.6(d): an increase/replacement failure uncured 15 days after
written notice makes the security drawable. -/
theorem draw_decom_replacement : drawDueDecom secRepl15 = true := by decide
/-- §11.6(d) at 14 days: not yet. -/
theorem draw_decom_replacement_not_yet :
    drawDueDecom secRepl14 = false := by decide

/-! ### Residue honesty

The derived predicate reduces to the residue inputs exactly where the
document stops defining, and to nothing else. -/

/-- With no judgment exercised, materiality is exactly the defined
categories: the `Judgment` record contributes nothing. -/
theorem material_residue_judgment (s : FacilityState) :
    material s noJudgment = definedMaterial s := by
  simp [material, noJudgment]

/-- In the quiet state, materiality is exactly the catch-all: the defined
categories contribute nothing, and (g) cannot fire without a false
representation in state. Whatever judgment remains, it is these two
channels and no others. -/
theorem material_residue_state (j : Judgment) :
    material blankState j = j.catchAll := by
  obtain ⟨c, r⟩ := j
  cases c <;> cases r <;> decide

/-! ### End to end: derived materiality drives the Stage 1 machine -/

/-- The derived case of a 30-day-unpaid amount is exactly Stage 1's
standard case — computed here, not assumed: material by §10.1(b),
curable (no §10.4 category), and a draw already due under §5.8 feeding
the machine's draw flag (see L6). -/
theorem unpaid30_case : caseOf unpaid30 noJudgment = stdCase := by decide

/-- **Derived entitlement.** From the derived layer alone: a state whose
only feature is an amount unpaid 30 days derives a material, curable
case, and in that derived case the Stage 1 machine reaches entitlement
on community and operator steps alone — no Arbiter. Materiality here is
proved from §10.1(b)'s clock, not handed to the machine. -/
theorem derived_entitlement :
    ReachableBy (remedies gnaTemplate) (caseOf unpaid30 noJudgment)
      (fun a => a ≠ .arbiter) ⟨.entitled, false⟩ := by
  rw [unpaid30_case]
  exact entitlement_branch_fires

/-- The same derived case reaches `halted` when the Arbiter acts: the
full ladder, driven end to end by a derived classification. -/
theorem derived_halt :
    ReachableBy (remedies gnaTemplate) (caseOf unpaid30 noJudgment)
      (fun _ => True) ⟨.halted, false⟩ := by
  rw [unpaid30_case]
  exact halt_branch_fires


/-! ## Stage 2, item 2 — Article 12 mechanics and §11.8 coverage continuity

Stage 1 proved successor invariance for a `transfer` that always succeeds
and changes only the owner field. The audit (Steps A5 + A4) found the
prose's teeth at the transfer moment itself. This section models them:

- a transfer *attempted* without the §12.2 written assumption is void —
  the owner does not change — and is itself a Material Breach not subject
  to cure (§§12.2, 10.4(a)), so it runs straight to entitlement;
- the §12.4 release of the transferor is a guarded transition with four
  conditions, and liability persists if any one of them fails;
- the Decommissioning Security's coverage is state, not an assumption of
  the start configuration: a posting gate (§11.2), continuity across a
  transfer (§11.8), and the §11.5 revaluation ratchet. -/

/-- A Transfer as §12.2 actually gates it: with the transferee's executed
written assumption delivered before closing, the transfer takes effect
(Stage 1's `transfer`); without it, the transfer is void as between the
parties and the agreement — and its owner — are unchanged. -/
def transferAttempt (a : Agreement) (o : Owner) : Bool → Agreement
  | true => transfer a o
  | false => a

/-- With the assumption, the attempt is exactly Stage 1's transfer, and
Stage 1's invariance results apply to it unchanged. -/
theorem attempt_with_assumption (a : Agreement) (o : Owner) :
    transferAttempt a o true = transfer a o := rfl

/-- Without the assumption, the attempt changes nothing: the transfer is
void (§12.2), so the owner — and every feature — stays as it was. -/
theorem attempt_without_assumption (a : Agreement) (o : Owner) :
    transferAttempt a o false = a := rfl

/-- An effective (assumed) transfer preserves every feature, by Stage 1's
`transfer_features` read through `attempt_with_assumption`. -/
theorem effective_transfer_features (a : Agreement) (o : Owner) :
    (transferAttempt a o true).communitySeat = a.communitySeat ∧
    (transferAttempt a o true).discontinuance = a.discontinuance ∧
    (transferAttempt a o true).decomSecurity = a.decomSecurity ∧
    remedies (transferAttempt a o true) = remedies a := by
  rw [attempt_with_assumption]
  exact ⟨(transfer_features a o).1, (transfer_features a o).2.2.1,
    (transfer_features a o).2.2.2.1, (transfer_features a o).2.2.2.2.2.2.2⟩

/-- The other half of §12.2: the void attempt is a no-cure Material
Breach, so in the derived case of the attempt (`badTransfer` — the state
whose `transferNoAssumption` flag is set) the Stage 1 machine reaches
entitlement on non-Arbiter steps alone. The unguarded transfer is a path
to entitlement the always-succeeds `transfer` could not express. -/
theorem void_transfer_entitles :
    ReachableBy (remedies gnaTemplate) (caseOf badTransfer noJudgment)
      (fun a => a ≠ .arbiter) ⟨.entitled, false⟩ := by
  have hcase : caseOf badTransfer noJudgment = noCureCase := by decide
  rw [hcase]
  exact no_cure_branch_fires

/-! ### The §12.4 release gate -/

/-- The facts §12.4 consults at the moment of a release: the §12.2
assumption has been delivered, the Decommissioning Security is in place
in the full amount then required, no uncured Material Breach exists, and
the Community Party has signed the written release — plus whether a
release has in fact been granted. -/
structure ReleaseFacts where
  assumptionDelivered : Bool
  securityInFull : Bool
  noUncuredBreach : Bool
  releaseSigned : Bool
  released : Bool
deriving DecidableEq, Repr

/-- The four §12.4 conditions, as one predicate over the facts. -/
def releaseConditions (f : ReleaseFacts) : Bool :=
  f.assumptionDelivered && f.securityInFull && f.noUncuredBreach &&
  f.releaseSigned

/-- Default continuing liability (§12.4, first sentence): a Transfer does
not release the Operator; the transferor is liable until a release is
granted. -/
def transferorLiable (f : ReleaseFacts) : Bool := !f.released

/-- The only release transition: the guarded grant of §12.4. It fires
only when all four conditions hold, and it changes nothing but the
`released` flag — the conditions are evaluated at the time of the
release, as the section states. -/
inductive ReleaseStep : ReleaseFacts → ReleaseFacts → Prop where
  | grant {f : ReleaseFacts} (h : releaseConditions f = true)
      (hr : f.released = false) :
      ReleaseStep f { f with released := true }

/-- Reachability of release states from an initial facts record. -/
inductive ReleaseReachable (start : ReleaseFacts) : ReleaseFacts → Prop where
  | start : ReleaseReachable start start
  | step {f₁ f₂ : ReleaseFacts} (h : ReleaseReachable start f₁)
      (hs : ReleaseStep f₁ f₂) : ReleaseReachable start f₂

/-- A grant step is exactly the four conditions, and it touches nothing
else. -/
theorem release_step_conditions {f f' : ReleaseFacts}
    (h : ReleaseStep f f') :
    releaseConditions f = true ∧ f' = { f with released := true } := by
  cases h with
  | grant hc _ => exact ⟨hc, rfl⟩

/-- No grant exists when any condition fails: the release transition is
absent, not merely discouraged. -/
theorem no_release_without_conditions {f : ReleaseFacts}
    (h : releaseConditions f = false) : ¬ ∃ f', ReleaseStep f f' := by
  rintro ⟨f', hs⟩
  cases hs with
  | grant hc _ => rw [h] at hc; exact Bool.noConfusion hc

/-- **The release gate, over reachability.** From an unreleased start,
any reachable state's four fact fields are the start's, and if the
transferor has been released in a reachable state, the four §12.4
conditions held — so liability persists through every reachable state in
which any one condition fails. -/
theorem release_reachable_conditions {s f : ReleaseFacts}
    (hs : s.released = false) (h : ReleaseReachable s f) :
    f.assumptionDelivered = s.assumptionDelivered ∧
    f.securityInFull = s.securityInFull ∧
    f.noUncuredBreach = s.noUncuredBreach ∧
    f.releaseSigned = s.releaseSigned ∧
    (f.released = true → releaseConditions s = true) := by
  induction h with
  | start =>
    refine ⟨rfl, rfl, rfl, rfl, ?_⟩
    intro hh
    rw [hs] at hh
    exact Bool.noConfusion hh
  | step _ hstep ih =>
    obtain ⟨h1, h2, h3, h4, _⟩ := ih
    cases hstep with
    | grant hc _ =>
      refine ⟨h1, h2, h3, h4, fun _ => ?_⟩
      have hcond : releaseConditions s = releaseConditions
          ⟨s.assumptionDelivered, s.securityInFull, s.noUncuredBreach,
            s.releaseSigned, s.released⟩ := rfl
      rw [← h1, ← h2, ← h3, ← h4] at hcond
      rw [hcond]
      exact hc

/-- All four conditions hold and no release yet: the transferor is still
liable (the default), and the grant step fires. -/
def fullReleaseFacts : ReleaseFacts := ⟨true, true, true, true, false⟩

theorem release_fires_when_all_hold :
    ReleaseStep fullReleaseFacts
      ⟨true, true, true, true, true⟩ :=
  .grant (by decide) rfl

theorem liable_until_granted :
    transferorLiable fullReleaseFacts = true := rfl

/-- Near-miss 1: no assumption delivered — no release step exists. -/
theorem no_release_no_assumption :
    ¬ ∃ f', ReleaseStep ⟨false, true, true, true, false⟩ f' :=
  no_release_without_conditions (by decide)

/-- Near-miss 2: security not in place in full — no release step. -/
theorem no_release_security_short :
    ¬ ∃ f', ReleaseStep ⟨true, false, true, true, false⟩ f' :=
  no_release_without_conditions (by decide)

/-- Near-miss 3: an uncured Material Breach exists — no release step. -/
theorem no_release_uncured_breach :
    ¬ ∃ f', ReleaseStep ⟨true, true, false, true, false⟩ f' :=
  no_release_without_conditions (by decide)

/-- Near-miss 4: the Community Party has not signed — no release step. -/
theorem no_release_unsigned :
    ¬ ∃ f', ReleaseStep ⟨true, true, true, false, false⟩ f' :=
  no_release_without_conditions (by decide)

/-! ### Security coverage as state (§§11.2, 11.5, 11.8) -/

/-- Phases of the coverage machine: before operations commence, and
operating. The ladder machine of Stage 1 starts at `operating`; this
machine is about what must be true before that start is reachable. -/
inductive CovPhase where
  | preOps
  | operating
deriving DecidableEq, Repr

/-- Coverage state for the Decommissioning Security: the phase, whether
an instrument has been delivered, and the posted vs. required amounts
(§11.3's amount, carried as state — see L16). -/
structure CovState where
  phase : CovPhase
  posted : Bool
  amount : Nat
  required : Nat
deriving DecidableEq, Repr

/-- Covered: an instrument is in place for at least the required
amount. -/
def covCovered (s : CovState) : Bool :=
  s.posted && decide (s.amount ≥ s.required)

/-- Steps of the coverage machine. `post` is the §11.2 delivery of an
instrument in some amount; `commence` is the start of operations, and it
exists only from a covered state — the posting gate as a transition
guard. -/
inductive CovStep : CovState → CovState → Prop where
  | post {a r : Nat} (n : Nat) :
      CovStep ⟨.preOps, false, a, r⟩ ⟨.preOps, true, n, r⟩
  | commence {p : Bool} {a r : Nat}
      (h : covCovered ⟨.preOps, p, a, r⟩ = true) :
      CovStep ⟨.preOps, p, a, r⟩ ⟨.operating, p, a, r⟩

/-- Coverage reachability from the pre-operations start: nothing posted,
nothing yet required to have been delivered. -/
inductive CovReachable (r : Nat) : CovState → Prop where
  | start : CovReachable r ⟨.preOps, false, 0, r⟩
  | step {s₁ s₂ : CovState} (h : CovReachable r s₁) (hs : CovStep s₁ s₂) :
      CovReachable r s₂

/-- **The posting gate.** Every reachable operating state is covered:
operations cannot commence — in any reachable state — with the
Decommissioning Security unposted or short. (The failure to post by the
§11.2 date is separately a no-cure Material Breach, §10.4(b); the derived
layer's `posting_incurable` is that classification.) -/
theorem operating_covered {r : Nat} {s : CovState}
    (h : CovReachable r s) : s.phase = .operating → covCovered s = true := by
  induction h with
  | start => intro hp; exact CovPhase.noConfusion hp
  | step _ hstep _ =>
    intro hp
    cases hstep with
    | post => exact CovPhase.noConfusion hp
    | commence hc => exact hc

/-- The gate is not vacuous: posting the full required amount and then
commencing is a reachable run. -/
theorem covered_operations_reachable :
    CovReachable 100 ⟨.operating, true, 100, 100⟩ :=
  .step (.step .start (.post 100)) (.commence (by decide))

/-- And the gate binds: from the unposted start there is no step into an
operating state at all. -/
theorem no_commence_unposted :
    ¬ ∃ s', CovStep ⟨.preOps, false, 0, 100⟩ s' ∧ s'.phase = .operating := by
  rintro ⟨s', hs, hp⟩
  cases hs with
  | post => exact CovPhase.noConfusion hp
  | commence hc => exact absurd hc (by decide)

/-! #### Continuity across transfer (§11.8) -/

/-- The instrument-swap state of §11.8: the transferor's instrument is in
place, the transferee's replacement has been delivered, and the
Community Party has accepted the replacement in writing. -/
structure SwapState where
  oldInPlace : Bool
  replDelivered : Bool
  replAccepted : Bool
deriving DecidableEq, Repr

/-- §11.8's coverage condition: the facility is secured while the old
instrument stands, or once the replacement is both delivered and
accepted. -/
def swapCovered (s : SwapState) : Bool :=
  s.oldInPlace || (s.replDelivered && s.replAccepted)

/-- Swap steps. The old instrument may be retired only after the
replacement is delivered *and* accepted — the guard is the section. -/
inductive SwapStep : SwapState → SwapState → Prop where
  | deliver {s : SwapState} : SwapStep s { s with replDelivered := true }
  | accept {s : SwapState} (h : s.replDelivered = true) :
      SwapStep s { s with replAccepted := true }
  | retire {s : SwapState} (h₁ : s.replDelivered = true)
      (h₂ : s.replAccepted = true) :
      SwapStep s { s with oldInPlace := false }

/-- Swap reachability from the pre-transfer state: old instrument in
place, no replacement yet. -/
inductive SwapReachable : SwapState → Prop where
  | start : SwapReachable ⟨true, false, false⟩
  | step {s₁ s₂ : SwapState} (h : SwapReachable s₁) (hs : SwapStep s₁ s₂) :
      SwapReachable s₂

/-- Every swap step preserves coverage. -/
theorem swap_step_covered {s s' : SwapState} (hc : swapCovered s = true)
    (h : SwapStep s s') : swapCovered s' = true := by
  obtain ⟨o, d, a⟩ := s
  cases h with
  | deliver => cases o <;> cases d <;> cases a <;> simp_all [swapCovered]
  | accept => cases o <;> cases d <;> cases a <;> simp_all [swapCovered]
  | retire => cases o <;> cases d <;> cases a <;> simp_all [swapCovered]

/-- **Coverage never gaps across a transfer.** In every state reachable
by the §11.8 swap, the facility is covered: the transferor's instrument
remains in place until the transferee's replacement is delivered and
accepted in writing, which is exactly the moment successor invariance is
exercised. -/
theorem swap_never_gaps {s : SwapState} (h : SwapReachable s) :
    swapCovered s = true := by
  induction h with
  | start => decide
  | step _ hstep ih => exact swap_step_covered ih hstep

/-- The swap completes: deliver, accept, retire — covered throughout,
ending on the replacement instrument alone. -/
theorem swap_completes :
    SwapReachable ⟨false, true, true⟩ :=
  .step (.step (.step .start .deliver) (.accept rfl)) (.retire rfl rfl)

/-- The guard binds: a delivered-but-unaccepted replacement cannot be
retired onto — no step from that state clears the old instrument. -/
theorem no_retire_before_acceptance :
    ¬ ∃ s', SwapStep ⟨true, true, false⟩ s' ∧ s'.oldInPlace = false := by
  rintro ⟨s', hs, hf⟩
  cases hs with
  | deliver => exact Bool.noConfusion hf
  | accept => exact Bool.noConfusion hf
  | retire _ h₂ => exact Bool.noConfusion h₂

/-! #### The revaluation ratchet (§11.5) -/

/-- Actors for the security-amount machine: the Operator (who must
increase), the Community Party (whose signature alone permits a
decrease), and the Independent Engineer (whose re-estimate sets the
required amount). -/
inductive SecActor where
  | operator
  | community
  | engineer
deriving DecidableEq, Repr

/-- The posted vs. required amounts of §11.3/§11.5. -/
structure SecAmount where
  required : Nat
  amount : Nat
deriving DecidableEq, Repr

/-- Steps over the security amount. `reestimate` is §11.5's periodic /
expansion / legal-change re-estimate, setting a new required amount.
`increase` is the Operator's compelled response when the re-estimate
exceeds the posted amount: the posted amount rises to at least the
required amount (and never falls — an increase step is not a decrease in
disguise). `decrease` exists only as a Community Party step: "the amount
may be decreased only by a written instrument signed by the Community
Party" (§11.5). -/
inductive SecStep : SecAmount → SecActor → SecAmount → Prop where
  | reestimate {s : SecAmount} (n : Nat) :
      SecStep s .engineer { s with required := n }
  | increase {s : SecAmount} {n : Nat} (h₁ : s.required ≤ n)
      (h₂ : s.amount ≤ n) :
      SecStep s .operator { s with amount := n }
  | decrease {s : SecAmount} {n : Nat} (h : n < s.amount) :
      SecStep s .community { s with amount := n }

/-- Reachability over amount steps whose actor satisfies `allowed` —
the Stage 1 `ReachableBy` pattern, reused for an actor-restriction
result of the same shape as `arbiter_necessity`. -/
inductive SecReachableBy (allowed : SecActor → Prop) (start : SecAmount) :
    SecAmount → Prop where
  | start : SecReachableBy allowed start start
  | step {s₁ s₂ : SecAmount} {a : SecActor}
      (h : SecReachableBy allowed start s₁) (ha : allowed a)
      (hs : SecStep s₁ a s₂) : SecReachableBy allowed start s₂

/-- One-step analysis for the amount machine: an Engineer step leaves
the amount untouched, an Operator step never lowers it, and the only
remaining actor is the Community Party. -/
theorem step_amount_cases {s s' : SecAmount} {a : SecActor}
    (h : SecStep s a s') :
    (a = .engineer ∧ s'.amount = s.amount) ∨
    (a = .operator ∧ s.amount ≤ s'.amount) ∨
    a = .community := by
  cases h with
  | reestimate => exact Or.inl ⟨rfl, rfl⟩
  | increase _ h₂ => exact Or.inr (Or.inl ⟨rfl, h₂⟩)
  | decrease => exact Or.inr (Or.inr rfl)

/-- **The ratchet's teeth.** A step that lowers the posted amount is a
Community Party step: neither the Operator nor the Engineer can lower
it, whatever the re-estimate says. -/
theorem decrease_is_community {s s' : SecAmount} {a : SecActor}
    (h : SecStep s a s') (hdec : s'.amount < s.amount) : a = .community := by
  rcases step_amount_cases h with ⟨_, hamt⟩ | ⟨_, hle⟩ | hcomm
  · rw [hamt] at hdec; exact absurd hdec (Nat.lt_irrefl _)
  · omega
  · exact hcomm

/-- **No decrease without the Community Party, over any path.** In
community-free reachability the posted amount never falls: re-estimates
move only the requirement, and the only amount-moving step available is
the Operator's increase. -/
theorem ratchet_monotone {s₀ s : SecAmount}
    (h : SecReachableBy (fun a => a ≠ .community) s₀ s) :
    s₀.amount ≤ s.amount := by
  induction h with
  | start => exact Nat.le_refl _
  | step _ ha hstep ih =>
    cases hstep with
    | reestimate => exact ih
    | increase _ h₂ => exact Nat.le_trans ih h₂
    | decrease => exact absurd rfl ha

/-- The ratchet fires: a re-estimate above the posted amount, then the
Operator's compelled increase to the new requirement. -/
theorem ratchet_fires :
    SecReachableBy (fun _ => True) ⟨100, 100⟩ ⟨150, 150⟩ :=
  .step (.step .start trivial (.reestimate 150)) trivial
    (.increase (Nat.le_refl 150) (by decide))

/-- And a decrease fires only in the Community Party's hands. -/
theorem decrease_fires_by_community :
    SecStep ⟨100, 150⟩ .community ⟨100, 120⟩ :=
  .decrease (by decide)


/-! ## Stage 2, item 3 — the governance-validity package (Articles 3–4)

Stage 1's `communitySeat` is a Bool: it asserts the document's headline
claim. The audit (Steps A1) found the text makes the seat *structural*.
This section models the two bodies' composition as state and proves the
structure: the community majority as an invariant, the validity floors
on acts, and the anti-dismantling restrictions. The invariant is stated
over *allocated* seats; occupancy (who is currently seated) is governed
by the vacancy and backfill steps (see L17). -/

/-- Actors of the governance machine. Stage 1's single `community`
collapses bodies the document distinguishes; here the Community Party,
the Oversight Committee, the Funds Board, the Municipality, the
selecting body or process of §3.3, and the Community Members acting
under §3.3(c) are separate actors, because their powers differ. -/
inductive GovActor where
  | communityParty
  | oversightCommittee
  | fundsBoard
  | operator
  | municipality
  | selectingBody
  | communityMembers
deriving DecidableEq, Repr

/-- The four enumerated removal grounds of §3.5: three consecutive
unexcused absences; loss of Host Community residency; a §3.3(b) conflict
arising during service; conviction of a felony. Removal is only by the
selecting body, and only for one of these. -/
inductive RemovalGround where
  | absence
  | residency
  | conflict
  | felony
deriving DecidableEq, Repr

/-- A body's allocated seats, by class (§§3.2, 4.2): Community Member
seats, Operator seats, and the Municipal seat (1 while the Municipality
holds it, 0 after the §3.2(c) conversion). -/
structure SeatPlan where
  comm : Nat
  oper : Nat
  muni : Nat
deriving DecidableEq, Repr

/-- "Community Members shall at all times hold a majority of the voting
seats" (§§3.2, 4.2), as a predicate over the allocation. -/
def planMajority (p : SeatPlan) : Prop :=
  2 * p.comm > p.comm + p.oper + p.muni

/-- The template's allocation for both bodies (§§3.2, 4.2): 4 Community
Members, 2 Operator members, 1 Municipal member. -/
def gnaPlan : SeatPlan := ⟨4, 2, 1⟩

/-- The template's allocation is a community majority: 4 of 7. -/
theorem gna_plan_majority : planMajority gnaPlan := by
  show (2 * 4 > 4 + 2 + 1)
  decide

/-- The §3.2(c) conversion as a plan transformation: the Municipal seat
becomes an additional Community Member seat. -/
def convertPlan (p : SeatPlan) : SeatPlan := ⟨p.comm + 1, p.oper, 0⟩

/-- Conversion preserves the majority invariant — indeed strengthens
it — and preserves the total number of seats. -/
theorem convert_majority {p : SeatPlan} (h : planMajority p)
    (hm : p.muni = 1) : planMajority (convertPlan p) := by
  have h' : 2 * p.comm > p.comm + p.oper + p.muni := h
  show 2 * (p.comm + 1) > p.comm + 1 + p.oper + 0
  omega

theorem convert_total {p : SeatPlan} (hm : p.muni = 1) :
    (convertPlan p).comm + (convertPlan p).oper + (convertPlan p).muni =
    p.comm + p.oper + p.muni := by
  show (p.comm + 1) + p.oper + 0 = p.comm + p.oper + p.muni
  omega

/-- Governance state: the seat allocation, the occupancy of the
Community and Operator seats, the Municipal seat's occupancy and lapse
flags, the §3.3(c) selection-failure flag, and the two §4.7 protected
flags — whether a body stands suspended, and whether its funding stands
withheld. No step below ever sets `suspended` or clears `funded`; the
invariant theorem proves that is a property of the whole machine, not
an assumption about the start state. -/
structure BodyState where
  plan : SeatPlan
  commSeated : Nat
  operSeated : Nat
  muniSeated : Bool
  muniLapsed : Bool
  selectFailed : Bool
  suspended : Bool
  funded : Bool
deriving DecidableEq, Repr

/-- Both bodies as established (§§3.1, 4.1): the template allocation,
Community seats filled, the Operator's members appointed, the Municipal
seat not yet filled and not yet lapsed, nothing suspended, funding
intact. -/
def initialBody : BodyState :=
  ⟨gnaPlan, 4, 2, false, false, false, false, true⟩

/-- Steps of the governance machine. Durations in the text (the
Municipality's 60 days in §3.2(c), the selecting process's 45 days in
§3.3(c)) are steps here, not clocks (see L4): `muniFails` records that
the window ran without an appointment, `selectingFails` that the
§3.3(c) window ran without a selection. -/
inductive GovStep : BodyState → GovActor → BodyState → Prop where
  /-- The Municipality appoints its member (§§3.2(c), 4.2(c)). -/
  | muniAppoints {s : BodyState} (h₁ : s.plan.muni = 1)
      (h₂ : s.muniSeated = false) :
      GovStep s .municipality { s with muniSeated := true }
  /-- The Municipality declines or fails to appoint within its window
  (§3.2(c)): the precondition of the conversion. -/
  | muniFails {s : BodyState} (h₁ : s.plan.muni = 1)
      (h₂ : s.muniSeated = false) (h₃ : s.muniLapsed = false) :
      GovStep s .municipality { s with muniLapsed := true }
  /-- The conversion itself (§3.2(c)): the lapsed Municipal seat is
  filled as an additional Community Member seat. -/
  | convert {s : BodyState} (h₁ : s.muniLapsed = true)
      (h₂ : s.plan.muni = 1) :
      GovStep s .communityParty
        { s with plan := ⟨s.plan.comm + 1, s.plan.oper, 0⟩, muniLapsed := false }
  /-- The selecting body or process fails to fill a Community Member
  seat within its window (§3.3(c)): the precondition of the backfill. -/
  | selectingFails {s : BodyState} :
      GovStep s .selectingBody { s with selectFailed := true }
  /-- Removal of a Community Member (§3.5): only by the selecting body,
  only for an enumerated ground. -/
  | removeCommunity {s : BodyState} (g : RemovalGround)
      (h : 1 ≤ s.commSeated) :
      GovStep s .selectingBody { s with commSeated := s.commSeated - 1 }
  /-- The §3.3(c) backfill: the remaining Community Members appoint a
  resident to a seat the selecting process failed to fill. -/
  | backfill {s : BodyState} (h₁ : s.selectFailed = true)
      (h₂ : s.commSeated < s.plan.comm) :
      GovStep s .communityMembers
        { s with commSeated := s.commSeated + 1, selectFailed := false }
  /-- The Operator appoints its own members (§§3.2(b), 4.2(b)) — the
  only Operator step in this machine, and it touches nothing but the
  Operator's own occupancy. -/
  | operatorAppointsOwn {s : BodyState} :
      GovStep s .operator { s with operSeated := s.plan.oper }

/-- Governance reachability from the established bodies. -/
inductive GovReachable : BodyState → Prop where
  | start : GovReachable initialBody
  | step {s₁ s₂ : BodyState} {a : GovActor} (h : GovReachable s₁)
      (hs : GovStep s₁ a s₂) : GovReachable s₂

/-- The governance invariant: the community majority over the
allocation; occupancy never exceeding allocation; no body suspended; no
funding withheld (§§3.2, 4.2, 4.7). -/
def govInv (s : BodyState) : Prop :=
  planMajority s.plan ∧ s.commSeated ≤ s.plan.comm ∧
  s.operSeated ≤ s.plan.oper ∧ s.suspended = false ∧ s.funded = true

/-- The one-step analysis for the governance machine: every step
preserves the invariant. The conversion is the only step that changes
the allocation, and it strengthens the majority; the backfill is the
only step that raises Community occupancy, and its guard keeps it
within the allocation. -/
theorem gov_step_inv {s s' : BodyState} {a : GovActor}
    (h : GovStep s a s') (ih : govInv s) : govInv s' := by
  obtain ⟨hmaj, hcomm, hoper, hsusp, hfund⟩ := ih
  cases h with
  | muniAppoints _ _ => exact ⟨hmaj, hcomm, hoper, hsusp, hfund⟩
  | muniFails _ _ _ => exact ⟨hmaj, hcomm, hoper, hsusp, hfund⟩
  | selectingFails => exact ⟨hmaj, hcomm, hoper, hsusp, hfund⟩
  | operatorAppointsOwn =>
    exact ⟨hmaj, hcomm, Nat.le_refl _, hsusp, hfund⟩
  | convert _ h₂ =>
    refine ⟨?_, ?_, hoper, hsusp, hfund⟩
    · show 2 * (s.plan.comm + 1) > s.plan.comm + 1 + s.plan.oper + 0
      have hm : 2 * s.plan.comm > s.plan.comm + s.plan.oper + s.plan.muni :=
        hmaj
      omega
    · show s.commSeated ≤ s.plan.comm + 1
      omega
  | removeCommunity _ _ =>
    refine ⟨hmaj, ?_, hoper, hsusp, hfund⟩
    show s.commSeated - 1 ≤ s.plan.comm
    omega
  | backfill _ h₂ =>
    refine ⟨hmaj, ?_, hoper, hsusp, hfund⟩
    show s.commSeated + 1 ≤ s.plan.comm
    omega

/-- **The governance invariant holds of every reachable state.** In
particular the majority survives the municipal-seat conversion and the
vacancy/backfill cycle, and no reachable state has a body suspended or
its funding withheld — §4.7's prohibitions are properties of the
machine, not of anyone's restraint. -/
theorem gov_invariant {s : BodyState} (h : GovReachable s) : govInv s := by
  induction h with
  | start => exact ⟨gna_plan_majority, by decide, by decide, rfl, rfl⟩
  | step _ hstep ih => exact gov_step_inv hstep ih

/-- The conversion sequence fires: the Municipality fails to appoint,
and its seat becomes a Community Member seat, majority intact
throughout (by `gov_invariant`). -/
theorem conversion_fires :
    GovReachable
      { initialBody with
        plan := ⟨5, 2, 0⟩, muniLapsed := false } :=
  .step (.step .start (.muniFails rfl rfl rfl)) (.convert rfl rfl)

/-- The vacancy cycle fires: a removal for an enumerated ground, the
selecting process's failure, and the §3.3(c) backfill restore the
Community occupancy. -/
theorem vacancy_cycle_fires :
    GovReachable { initialBody with commSeated := 4 } :=
  .step (.step (.step .start (.removeCommunity .absence (by decide)))
    .selectingFails) (.backfill rfl (by decide))

/-! ### Anti-dismantling (§§3.5, 4.7) -/

/-- **No Operator step touches the governance structure.** The
Operator's only step in this machine appoints its own members; the
allocation, the Community occupancy, the Municipal seat, and the
§4.7 protected flags are all invariant under Operator action. -/
theorem operator_preserves_governance {s s' : BodyState}
    (h : GovStep s .operator s') :
    s'.plan = s.plan ∧ s'.commSeated = s.commSeated ∧
    s'.muniSeated = s.muniSeated ∧ s'.suspended = s.suspended ∧
    s'.funded = s.funded := by
  cases h with
  | operatorAppointsOwn => exact ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Community occupancy falls only by the selecting body's removal
step.** No other step — the Operator's, the Municipality's, the
Community Party's conversion, the backfill — reduces the number of
seated Community Members. Together with `gov_invariant` (which shows
suspension and funding-withholding occur in no reachable state at all),
this is §3.5's "the Operator has no power to remove, suspend, or refuse
to seat a Community Member" and §4.7's anti-dismantling rules as
actor-restriction theorems. -/
theorem removal_only_by_selecting {s s' : BodyState} {a : GovActor}
    (h : GovStep s a s') (hdec : s'.commSeated < s.commSeated) :
    a = .selectingBody := by
  cases h with
  | removeCommunity => rfl
  | muniAppoints _ _ =>
    have h' : s.commSeated < s.commSeated := hdec
    exact absurd h' (Nat.lt_irrefl _)
  | muniFails _ _ _ =>
    have h' : s.commSeated < s.commSeated := hdec
    exact absurd h' (Nat.lt_irrefl _)
  | convert _ _ =>
    have h' : s.commSeated < s.commSeated := hdec
    exact absurd h' (Nat.lt_irrefl _)
  | selectingFails => rfl
  | backfill _ _ =>
    have h' : s.commSeated + 1 < s.commSeated := hdec
    exact absurd h' (by omega)
  | operatorAppointsOwn =>
    have h' : s.commSeated < s.commSeated := hdec
    exact absurd h' (Nat.lt_irrefl _)

/-! ### Validity of acts (§§3.7, 4.3)

Validity is by construction: an act exists in the model only carrying
its validity proof, and the floor theorems are inversions — an act
taken without the community floor is not an irregular act, it is no
act at all. -/

/-- Left component of a true Bool conjunction. -/
theorem and_true_left {a b : Bool} (h : (a && b) = true) : a = true := by
  cases a <;> cases b <;> simp_all

/-- Right component of a true Bool conjunction. -/
theorem and_true_right {a b : Bool} (h : (a && b) = true) : b = true := by
  cases a <;> cases b <;> simp_all

/-- The meeting facts §§3.7 and 4.3 consult: how many members are
seated, how many are present, and how many of those present are
Community Members. -/
structure MeetingFacts where
  seated : Nat
  present : Nat
  commPresent : Nat
deriving DecidableEq, Repr

/-- Quorum (§3.7, applied to both bodies by §4.3): a majority of the
seated voting members, including at least 3 Community Members (and, as
a matter of arithmetic, no more Community Members present than members
present). -/
def quorumValid (f : MeetingFacts) : Bool :=
  decide (2 * f.present > f.seated) && decide (f.commPresent ≥ 3) &&
  decide (f.commPresent ≤ f.present)

/-- A valid Oversight Committee act: one taken at a meeting with a
§3.7 quorum. ("No act of the Oversight Committee is valid if taken at
a meeting without the Community Member quorum stated in this
Section.") -/
inductive CommitteeAct (f : MeetingFacts) : Prop where
  | mk (h : quorumValid f = true) : CommitteeAct f

/-- Inversion: every valid committee act had at least 3 Community
Members in its quorum, and a majority of the seated members present. -/
theorem committee_act_floor {f : MeetingFacts} (h : CommitteeAct f) :
    f.commPresent ≥ 3 ∧ 2 * f.present > f.seated := by
  obtain ⟨hq⟩ := h
  have hB : decide (f.commPresent ≥ 3) = true :=
    and_true_right (and_true_left hq)
  have hA : decide (2 * f.present > f.seated) = true :=
    and_true_left (and_true_left hq)
  exact ⟨of_decide_eq_true hB, of_decide_eq_true hA⟩

/-- A valid act fires: 5 of 7 seated present, 3 of them Community
Members. -/
theorem committee_act_fires : CommitteeAct ⟨7, 5, 3⟩ := .mk (by decide)

/-- No valid act with only 2 Community Members present, however many
others attend. -/
theorem committee_act_needs_floor :
    ¬ CommitteeAct ⟨7, 5, 2⟩ := by
  rintro ⟨hq⟩
  have hfalse : quorumValid ⟨7, 5, 2⟩ = false := by decide
  rw [hfalse] at hq
  exact Bool.noConfusion hq

/-- No valid act without a majority of the seated members present,
even with the Community floor met. -/
theorem committee_act_needs_quorum :
    ¬ CommitteeAct ⟨7, 3, 3⟩ := by
  rintro ⟨hq⟩
  have hfalse : quorumValid ⟨7, 3, 3⟩ = false := by decide
  rw [hfalse] at hq
  exact Bool.noConfusion hq

/-- The disbursement facts §4.3 consults: the affirmative Community
Member votes, the amount, the agreement's large-disbursement
threshold, and whether the meeting was open to residents. -/
structure DisbFacts where
  commAffirmative : Nat
  amount : Nat
  largeThreshold : Nat
  openMeeting : Bool
deriving DecidableEq, Repr

/-- Disbursement validity (§4.3): at least 3 affirmative Community
Member votes, and — for a disbursement above the threshold — approval
at an open meeting (§4.3(b)). -/
def disbValid (d : DisbFacts) : Bool :=
  decide (d.commAffirmative ≥ 3) &&
  (decide (d.amount ≤ d.largeThreshold) || d.openMeeting)

/-- A valid Funds Board disbursement: a §4.3 quorum at the meeting and
§4.3 validity on the vote. -/
inductive Disbursement (f : MeetingFacts) (d : DisbFacts) : Prop where
  | mk (hq : quorumValid f = true) (hd : disbValid d = true) :
      Disbursement f d

/-- Inversion: every valid disbursement received at least 3
affirmative Community Member votes (§4.3(a)). -/
theorem disbursement_floor {f : MeetingFacts} {d : DisbFacts}
    (h : Disbursement f d) : d.commAffirmative ≥ 3 := by
  obtain ⟨_, hd⟩ := h
  exact of_decide_eq_true (and_true_left hd)

/-- Inversion: every valid disbursement above the threshold was
approved at an open meeting (§4.3(b)). -/
theorem disbursement_large_needs_open {f : MeetingFacts} {d : DisbFacts}
    (h : Disbursement f d) (hlarge : d.amount > d.largeThreshold) :
    d.openMeeting = true := by
  obtain ⟨_, hd⟩ := h
  have h2 : (decide (d.amount ≤ d.largeThreshold) || d.openMeeting) =
      true := and_true_right hd
  cases hdec : decide (d.amount ≤ d.largeThreshold) with
  | false => simpa [hdec] using h2
  | true =>
    have hle : d.amount ≤ d.largeThreshold := of_decide_eq_true hdec
    exact absurd hlarge (by omega)

/-- A valid small disbursement fires: quorum met, 3 Community votes,
below the open-meeting threshold. -/
theorem disbursement_fires :
    Disbursement ⟨7, 5, 3⟩ ⟨3, 100, 1000, false⟩ :=
  .mk (by decide) (by decide)

/-- A valid large disbursement fires at an open meeting. -/
theorem disbursement_large_fires :
    Disbursement ⟨7, 5, 3⟩ ⟨3, 2000, 1000, true⟩ :=
  .mk (by decide) (by decide)

/-- No valid disbursement on 2 Community votes. -/
theorem disbursement_needs_votes :
    ¬ Disbursement ⟨7, 5, 3⟩ ⟨2, 100, 1000, false⟩ := by
  rintro ⟨_, hd⟩
  have hfalse : disbValid ⟨2, 100, 1000, false⟩ = false := by decide
  rw [hfalse] at hd
  exact Bool.noConfusion hd

/-- No valid large disbursement behind closed doors. -/
theorem disbursement_large_closed_invalid :
    ¬ Disbursement ⟨7, 5, 3⟩ ⟨3, 2000, 1000, false⟩ := by
  rintro ⟨_, hd⟩
  have hfalse : disbValid ⟨3, 2000, 1000, false⟩ = false := by decide
  rw [hfalse] at hd
  exact Bool.noConfusion hd

/-! ### Universality (§4.1) -/

/-- The bodies this Agreement creates. The type is closed: these are
all the bodies there are, which is what makes the universality
statement below a theorem rather than a hope (see L17). -/
inductive CreatedBody where
  | oversightCommittee
  | fundsBoard
deriving DecidableEq, Repr

/-- Which created bodies spend, allocate, or direct Community Fund
money (§4.1): the Funds Board administers every fund; the Oversight
Committee reviews accountings (§3.8(e)) but spends no fund money (its
own costs are the Operator's, under §3.9). -/
def spendsFundMoney : CreatedBody → Bool
  | .oversightCommittee => false
  | .fundsBoard => true

/-- Which created bodies Article 4's governance package governs: the
Funds Board, whose composition, quorum, and voting thresholds §§4.2–4.3
state (the Oversight Committee's are Article 3's, in the same form). -/
def governedByArt4 : CreatedBody → Bool
  | .oversightCommittee => false
  | .fundsBoard => true

/-- **§4.1 universality.** Every body created by this Agreement that
spends, allocates, or directs Community Fund money is subject to
Article 4: there is no side body spending fund money outside the
governance package. In this model the claim is by construction — the
closed `CreatedBody` type has no third body to construct — and the
ledger records that (L17); the theorem is the check that the two
assignments agree. -/
theorem art4_universality (b : CreatedBody)
    (h : spendsFundMoney b = true) : governedByArt4 b = true := by
  cases b with
  | oversightCommittee => exact absurd h (by decide)
  | fundsBoard => rfl

/-- Both created bodies carry the template's composition (§§3.2, 4.2
state the same 4/2/1 allocation for each), so the majority invariant's
allocation holds for each. -/
def bodyPlan : CreatedBody → SeatPlan := fun _ => gnaPlan

theorem body_majority (b : CreatedBody) : planMajority (bodyPlan b) :=
  gna_plan_majority


/-! ## Stage 2, item 4 — the payment lifecycle and the two-draw split

The audit (Steps A2 + A3) found two corrections to Stage 1's machine.
First, its single `drawSecurity` step is gated on `decomSecurity`, but
the document has *two* draws on two instruments: the §5.8 Payment
Letter of Credit draw, which exists whether or not any decommissioning
security does, and the §11.6 Decommissioning Security draw. Second,
§5.5(e) separates the instruments in both directions — neither secures
the other's obligations. Stage 2 item 1 derived the two draw
*predicates*; this section splits the draw *transition*.

The split lives in a second machine, `Step2`, whose ladder rungs are
Stage 1's but whose case facts are the derived classifications
themselves (`material`, `curable` over state), and whose configuration
carries two draw flags. Stage 1's `Step` is preserved verbatim — its
theorems stand as stated — and the bridge theorems at the end of the
machine section state exactly how the two machines relate, including
the one place they differ: Stage 1's draw was over-gated for §5.8. -/

/-- A `Step2` configuration: the ladder phase, and one drawn flag per
instrument. The flags are separate because the draws are separate
(§5.5(e)); remedies remain cumulative (§10.8), so neither flag is a
phase. -/
structure Config2 where
  phase : Phase
  drawnPay : Bool
  drawnDecom : Bool
deriving DecidableEq, Repr

/-- Where every `Step2` run starts. -/
def startConfig2 : Config2 := ⟨.operating, false, false⟩

/-- One actor-labelled step of the split machine, parameterised by the
agreement's remedies `r` and by the facility state and judgment the
derived layer classifies. The ladder rungs mirror Stage 1's, with
`material` and `curable` in place of the `Case` inputs; the two draw
rungs are new. -/
inductive Step2 (r : Remedies) (s : FacilityState) (j : Judgment) :
    Config2 → Actor → Config2 → Prop where
  /-- The Operator commits a Material Breach (§10.1, derived); notice
  under §10.2 puts the ladder in `noticed`. -/
  | breachOccurs {dp dd : Bool} (hm : material s j = true) :
      Step2 r s j ⟨.operating, dp, dd⟩ .operator ⟨.noticed, dp, dd⟩
  /-- Notice starts the §10.3 cure period, for a breach subject to
  cure (derived, §10.4). -/
  | noticeStartsCure {dp dd : Bool} (hc : curable s j = true) :
      Step2 r s j ⟨.noticed, dp, dd⟩ .community ⟨.curePeriod, dp, dd⟩
  /-- A §10.4 breach moves directly from notice to entitlement. -/
  | noCureEntitled {dp dd : Bool} (hc : curable s j = false) :
      Step2 r s j ⟨.noticed, dp, dd⟩ .community ⟨.entitled, dp, dd⟩
  /-- The Operator cures within the period (§10.3). -/
  | cureSucceeds {dp dd : Bool} :
      Step2 r s j ⟨.curePeriod, dp, dd⟩ .operator ⟨.operating, dp, dd⟩
  /-- The cure period expires uncured: entitlement (§10.5). -/
  | cureExpires {dp dd : Bool} :
      Step2 r s j ⟨.curePeriod, dp, dd⟩ .community ⟨.entitled, dp, dd⟩
  /-- The Arbiter orders discontinuance (§10.5(b) via §13.5(a)): the
  only `arbiter` step, existing only under a discontinuance clause. -/
  | arbiterHalts {dp dd : Bool} (hd : r.discontinuance = true) :
      Step2 r s j ⟨.entitled, dp, dd⟩ .arbiter ⟨.halted, dp, dd⟩
  /-- The §5.8 draw on the Payment Letter of Credit: any amount due
  under Article 5, §6.2(c) or §7.3.3 unpaid 10 days after its due date.
  Presented by the Community Party, from any phase, and — the section
  is express — "not conditioned on the notice or cure procedures of
  Article 10". It requires no decommissioning security: the correction
  to Stage 1's over-gated draw. -/
  | drawPayment {p : Phase} {dd : Bool} (hk : drawDuePayment s = true) :
      Step2 r s j ⟨p, false, dd⟩ .community ⟨p, true, dd⟩
  /-- The §11.6 draw on the Decommissioning Security: any of its four
  derived triggers, on the instrument Article 11 requires — so this
  rung, unlike the payment rung, does require the security to exist.
  Proceeds apply only to the §11.1 work (§11.7). -/
  | drawDecom {p : Phase} {dp : Bool} (hs : r.decomSecurity = true)
      (hk : drawDueDecom s = true) :
      Step2 r s j ⟨p, dp, false⟩ .community ⟨p, dp, true⟩

/-- Reachability in the split machine, from `startConfig2`. -/
inductive ReachableBy2 (r : Remedies) (s : FacilityState) (j : Judgment)
    (allowed : Actor → Prop) : Config2 → Prop where
  | start : ReachableBy2 r s j allowed startConfig2
  | step {c₁ c₂ : Config2} {a : Actor} (h : ReachableBy2 r s j allowed c₁)
      (ha : allowed a) (hs : Step2 r s j c₁ a c₂) :
      ReachableBy2 r s j allowed c₂

/-- The one-step analysis for `Step2`, as `step_phase` was for `Step`:
a step starting outside `halted` either stays outside it, or is the
Arbiter's discontinuance step under a clause-bearing agreement. Both
draws preserve the phase. -/
theorem step2_phase {r : Remedies} {s : FacilityState} {j : Judgment}
    {c₁ c₂ : Config2} {a : Actor} (hs : Step2 r s j c₁ a c₂)
    (h : c₁.phase ≠ .halted) :
    c₂.phase ≠ .halted ∨ (a = .arbiter ∧ r.discontinuance = true) := by
  cases hs with
  | breachOccurs => exact Or.inl (by simp)
  | noticeStartsCure => exact Or.inl (by simp)
  | noCureEntitled => exact Or.inl (by simp)
  | cureSucceeds => exact Or.inl (by simp)
  | cureExpires => exact Or.inl (by simp)
  | arbiterHalts hd => exact Or.inr ⟨rfl, hd⟩
  | drawPayment => exact Or.inl h
  | drawDecom => exact Or.inl h

/-- The suggestion-box theorem, over the split machine: without an
operative discontinuance clause, `halted` is unreachable however the
draws are split. -/
theorem suggestion_box2 {a : Agreement} (ha : a.discontinuance = false)
    {s : FacilityState} {j : Judgment} {allowed : Actor → Prop}
    {cfg : Config2} (h : ReachableBy2 (remedies a) s j allowed cfg) :
    cfg.phase ≠ .halted := by
  induction h with
  | start => decide
  | step _ _ hstep ih =>
    rcases step2_phase hstep ih with hne | ⟨_, hd⟩
    · exact hne
    · have hd' : a.discontinuance = true := hd
      rw [ha] at hd'
      exact Bool.noConfusion hd'

/-- Arbiter necessity, over the split machine: no arbiter-free path
reaches `halted`. The split draws change nothing here — both are
community steps that preserve the phase. -/
theorem arbiter_necessity2 {r : Remedies} {s : FacilityState}
    {j : Judgment} {cfg : Config2}
    (h : ReachableBy2 r s j (fun a => a ≠ .arbiter) cfg) :
    cfg.phase ≠ .halted := by
  induction h with
  | start => decide
  | step _ ha hstep ih =>
    rcases step2_phase hstep ih with hne | ⟨hactor, _⟩
    · exact hne
    · exact absurd hactor ha

/-! ### The draws, separately

Stage 1's `draw_is_community`, re-derived over the split: each
instrument's flag is changed by exactly one step, its own, and both
steps are the Community Party's. -/

/-- The only step that raises the payment-drawn flag is the §5.8 draw,
it is labelled `community`, and its condition is the derived §5.8
predicate — nothing about Article 10, nothing about the other
instrument. -/
theorem step2_drawPay_actor {r : Remedies} {s : FacilityState}
    {j : Judgment} {c c' : Config2} {a : Actor}
    (h : Step2 r s j c a c') (h0 : c.drawnPay = false)
    (h1 : c'.drawnPay = true) :
    a = .community ∧ drawDuePayment s = true := by
  cases h with
  | drawPayment hk => exact ⟨rfl, hk⟩
  | drawDecom => rw [h0] at h1; exact Bool.noConfusion h1
  | breachOccurs => rw [h0] at h1; exact Bool.noConfusion h1
  | noticeStartsCure => rw [h0] at h1; exact Bool.noConfusion h1
  | noCureEntitled => rw [h0] at h1; exact Bool.noConfusion h1
  | cureSucceeds => rw [h0] at h1; exact Bool.noConfusion h1
  | cureExpires => rw [h0] at h1; exact Bool.noConfusion h1
  | arbiterHalts => rw [h0] at h1; exact Bool.noConfusion h1

/-- The only step that raises the decommissioning-drawn flag is the
§11.6 draw, labelled `community`, gated on the instrument existing and
on a derived §11.6 trigger. -/
theorem step2_drawDecom_actor {r : Remedies} {s : FacilityState}
    {j : Judgment} {c c' : Config2} {a : Actor}
    (h : Step2 r s j c a c') (h0 : c.drawnDecom = false)
    (h1 : c'.drawnDecom = true) :
    a = .community ∧ r.decomSecurity = true ∧
    drawDueDecom s = true := by
  cases h with
  | drawDecom hs hk => exact ⟨rfl, hs, hk⟩
  | drawPayment => rw [h0] at h1; exact Bool.noConfusion h1
  | breachOccurs => rw [h0] at h1; exact Bool.noConfusion h1
  | noticeStartsCure => rw [h0] at h1; exact Bool.noConfusion h1
  | noCureEntitled => rw [h0] at h1; exact Bool.noConfusion h1
  | cureSucceeds => rw [h0] at h1; exact Bool.noConfusion h1
  | cureExpires => rw [h0] at h1; exact Bool.noConfusion h1
  | arbiterHalts => rw [h0] at h1; exact Bool.noConfusion h1

/-- A payment draw never touches the decommissioning flag: the §5.8
proceeds are the unpaid amount, not §11.1 money. -/
theorem pay_draw_leaves_decom {r : Remedies} {s : FacilityState}
    {j : Judgment} {c c' : Config2}
    (h : Step2 r s j c .community c') (h0 : c.drawnPay = false)
    (h1 : c'.drawnPay = true) : c'.drawnDecom = c.drawnDecom := by
  cases h with
  | drawPayment => rfl
  | drawDecom => rw [h0] at h1; exact Bool.noConfusion h1
  | noticeStartsCure => rw [h0] at h1
  | noCureEntitled => rw [h0] at h1
  | cureExpires => rw [h0] at h1

/-- A decommissioning draw never touches the payment flag: §11.7
proceeds apply only to the §11.1 work. -/
theorem decom_draw_leaves_pay {r : Remedies} {s : FacilityState}
    {j : Judgment} {c c' : Config2}
    (h : Step2 r s j c .community c') (h0 : c.drawnDecom = false)
    (h1 : c'.drawnDecom = true) : c'.drawnPay = c.drawnPay := by
  cases h with
  | drawDecom => rfl
  | drawPayment => rw [h0] at h1; exact Bool.noConfusion h1
  | noticeStartsCure => rw [h0] at h1
  | noCureEntitled => rw [h0] at h1
  | cureExpires => rw [h0] at h1

/-! ### Firing examples over the split -/

/-- **The §5.8 correction, firing.** Under remedy fields with *no*
decommissioning security at all (the NAACP instance's), an amount 15
days unpaid makes the payment draw available from `operating`, with no
Arbiter and no ladder steps. Stage 1's machine had no draw in this
state of affairs at all; §5.8 says there is one. -/
theorem pay_draw_fires_without_decom_security :
    ReachableBy2 (remedies naacpTemplate) unpaid15 noJudgment
      (fun a => a ≠ .arbiter) ⟨.operating, true, false⟩ :=
  .step .start (by decide) (.drawPayment (by decide))

/-- The §11.6 draw fires on its own trigger: 180 days ceased, no
restart plan. -/
theorem decom_draw_fires :
    ReachableBy2 (remedies gnaTemplate) cessation180 noJudgment
      (fun a => a ≠ .arbiter) ⟨.operating, false, true⟩ :=
  .step .start (by decide) (.drawDecom rfl (by decide))

/-- The derived ladder, end to end in the split machine: the 30-day
unpaid state derives materiality and curability, and reaches
entitlement on non-Arbiter steps — Stage 2 item 1's
`derived_entitlement`, without the `caseOf` bridge. -/
theorem derived_entitlement2 :
    ReachableBy2 (remedies gnaTemplate) unpaid30 noJudgment
      (fun a => a ≠ .arbiter) ⟨.entitled, false, false⟩ :=
  .step (.step (.step .start (by decide) (.breachOccurs (by decide)))
    (by decide) (.noticeStartsCure (by decide))) (by decide) .cureExpires

/-- And to `halted` when the Arbiter acts, in the same derived state. -/
theorem derived_halt2 :
    ReachableBy2 (remedies gnaTemplate) unpaid30 noJudgment
      (fun _ => True) ⟨.halted, false, false⟩ :=
  .step (.step (.step (.step .start trivial (.breachOccurs (by decide)))
    trivial (.noticeStartsCure (by decide))) trivial .cureExpires)
    trivial (.arbiterHalts rfl)

/-! ### Separation (§5.5(e)) -/

/-- In the 15-days-unpaid state, the payment draw is available and the
decommissioning draw is not — no step raises the decommissioning flag,
because no §11.6 trigger holds. -/
theorem pay_draw_only :
    (∃ c c', Step2 (remedies gnaTemplate) unpaid15 noJudgment c
      .community c' ∧ c.drawnPay = false ∧ c'.drawnPay = true) ∧
    ¬ ∃ c c' a, Step2 (remedies gnaTemplate) unpaid15 noJudgment c a c' ∧
      c.drawnDecom = false ∧ c'.drawnDecom = true := by
  constructor
  · exact ⟨⟨.operating, false, false⟩, ⟨.operating, true, false⟩,
      .drawPayment (by decide), rfl, rfl⟩
  · rintro ⟨c, c', a, h, h0, h1⟩
    obtain ⟨_, _, hk⟩ := step2_drawDecom_actor h h0 h1
    have hfalse : drawDueDecom unpaid15 = false := by decide
    rw [hfalse] at hk
    exact Bool.noConfusion hk

/-- In the 180-days-ceased state, the decommissioning draw is
available and the payment draw is not — nothing is due and unpaid, so
§5.8's clock has not run. -/
theorem decom_draw_only :
    (∃ c c', Step2 (remedies gnaTemplate) cessation180 noJudgment c
      .community c' ∧ c.drawnDecom = false ∧ c'.drawnDecom = true) ∧
    ¬ ∃ c c' a, Step2 (remedies gnaTemplate) cessation180 noJudgment c a
      c' ∧ c.drawnPay = false ∧ c'.drawnPay = true := by
  constructor
  · exact ⟨⟨.operating, false, false⟩, ⟨.operating, false, true⟩,
      .drawDecom rfl (by decide), rfl, rfl⟩
  · rintro ⟨c, c', a, h, h0, h1⟩
    obtain ⟨_, hk⟩ := step2_drawPay_actor h h0 h1
    have hfalse : drawDuePayment cessation180 = false := by decide
    rw [hfalse] at hk
    exact Bool.noConfusion hk

/-- The obligations each instrument secures, as the document states
them: the Payment Letter of Credit secures the §5.8 obligations —
Article 5 amounts, §6.2(c) shortfall payments, §7.3.3 shortfall
payments — "and no others" (§5.7); the Decommissioning Security
secures the §11.1 work only (§§5.5(e), 11.2). -/
inductive Obligation where
  | art5Amount
  | jobShortfall
  | energyShortfall
  | decomWork
deriving DecidableEq, Repr

/-- The two security instruments of the document. -/
inductive Instrument where
  | paymentLOC
  | decomSecurity
deriving DecidableEq, Repr

/-- The securing relation of §§5.5(e), 5.7, 11.2, as a table. -/
def secures : Instrument → Obligation → Bool
  | .paymentLOC, .art5Amount => true
  | .paymentLOC, .jobShortfall => true
  | .paymentLOC, .energyShortfall => true
  | .paymentLOC, .decomWork => false
  | .decomSecurity, .art5Amount => false
  | .decomSecurity, .jobShortfall => false
  | .decomSecurity, .energyShortfall => false
  | .decomSecurity, .decomWork => true

/-- **§5.5(e), both directions at once:** no obligation is secured by
both instruments — so neither instrument's draw can satisfy the
other's obligations, which is the classification the two machine-level
flag lemmas above act out. -/
theorem instruments_disjoint (o : Obligation) :
    ¬ (secures .paymentLOC o = true ∧ secures .decomSecurity o = true) := by
  cases o <;> decide

/-- The Payment Letter of Credit is not a source for decommissioning
(§5.5(e), second sentence). -/
theorem payment_loc_never_decom :
    secures .paymentLOC .decomWork = false := rfl

/-- The Decommissioning Security is not a source for unpaid Community
Fund installments (§5.5(e), first sentence). -/
theorem decom_security_never_payments :
    secures .decomSecurity .art5Amount = false ∧
    secures .decomSecurity .jobShortfall = false ∧
    secures .decomSecurity .energyShortfall = false :=
  ⟨rfl, rfl, rfl⟩

/-! ### The bridge to Stage 1's machine

Stage 1's `Step` is untouched. These theorems state how the machines
relate, so the older results keep their meaning and the correction is
located exactly. -/

/-- Stage 1's draw flag is, by construction of `caseOf`, the
disjunction of the two derived predicates — the breadth Stage 1's
input always had (see L6). -/
theorem caseOf_drawDue (s : FacilityState) (j : Judgment) :
    (caseOf s j).drawDue = (drawDuePayment s || drawDueDecom s) := rfl

/-- A decommissioning draw in `Step2` is a draw in Stage 1's machine
under the derived case: the §11.6 rung refines Stage 1's single draw
without remainder. -/
theorem step2_decom_draw_to_step1 {r : Remedies} {s : FacilityState}
    {j : Judgment} {c c' : Config2} (h : Step2 r s j c .community c')
    (h0 : c.drawnDecom = false) (h1 : c'.drawnDecom = true) :
    Step r (caseOf s j) ⟨c.phase, false⟩ .community ⟨c.phase, true⟩ := by
  obtain ⟨_, hsec, hk⟩ := step2_drawDecom_actor h h0 h1
  exact Step.drawSecurity hsec (by simp [caseOf_drawDue, hk])

/-- A payment draw in `Step2` is a draw in Stage 1's machine *provided
the agreement also has decommissioning security* — the proviso is
Stage 1's over-gating, stated as a hypothesis so it cannot be missed:
where the proviso fails, Stage 1's machine has no draw and `Step2`'s
payment rung is the correction (`pay_draw_fires_without_decom_security`). -/
theorem step2_pay_draw_to_step1 {r : Remedies} {s : FacilityState}
    {j : Judgment} {c c' : Config2} (hsec : r.decomSecurity = true)
    (h : Step2 r s j c .community c') (h0 : c.drawnPay = false)
    (h1 : c'.drawnPay = true) :
    Step r (caseOf s j) ⟨c.phase, false⟩ .community ⟨c.phase, true⟩ := by
  obtain ⟨_, hk⟩ := step2_drawPay_actor h h0 h1
  exact Step.drawSecurity hsec (by simp [caseOf_drawDue, hk])

/-- Conversely, a Stage 1 draw under a derived case is always
explained by at least one of the two instruments' derived predicates:
the split refines the single draw, it does not widen it. -/
theorem step1_draw_splits {r : Remedies} {s : FacilityState}
    {j : Judgment} {p : Phase}
    (h : Step r (caseOf s j) ⟨p, false⟩ .community ⟨p, true⟩) :
    drawDuePayment s = true ∨ drawDueDecom s = true := by
  cases h with
  | drawSecurity _ hk =>
    have h2 : (drawDuePayment s || drawDueDecom s) = true := by
      rw [← caseOf_drawDue]
      exact hk
    cases hdp : drawDuePayment s with
    | true => exact Or.inl rfl
    | false =>
      rw [hdp] at h2
      exact Or.inr h2

/-! ### The payment lifecycle (§§5.2–5.5)

An installment, reduced to the two facts its lifecycle turns on:
whether its §5.3 trigger has occurred, and whether it has been settled
— paid by the Operator, or satisfied by a §5.8 draw on the Payment
Letter of Credit. Amounts are not tracked (see L18); due-ness is. -/

/-- One §5.3 installment: its trigger state and its settlement state. -/
structure Installment where
  triggered : Bool
  settled : Bool
deriving DecidableEq, Repr

/-- Due-ness (§§5.2, 5.3): an installment is due exactly when its
trigger has occurred and it has not been settled. No provision
conditions a triggered amount on the Facility's revenue, profitability,
power draw, or continued operation (§5.2) — there is no field here for
such a condition to consult. -/
def instDue (i : Installment) : Bool := i.triggered && !i.settled

/-- Facility lifecycle events, from an installment's point of view. -/
inductive LifeEvent where
  | trigger
  | suspend
  | shutdown
  | permCease
  | pay
  | drawSettle
deriving DecidableEq, Repr

/-- What an event does to an installment. A trigger sets `triggered`;
payment and a §5.8 draw settle. Suspension, shutdown, and permanent
cessation do *nothing* to the installment — that identity is §5.3's
final sentence ("a trigger that has occurred is not reversed by a
later suspension or shutdown") and §5.5(c), stated as a definition the
theorems below then read. -/
def applyEvent (i : Installment) : LifeEvent → Installment
  | .trigger => { i with triggered := true }
  | .suspend => i
  | .shutdown => i
  | .permCease => i
  | .pay => { i with settled := true }
  | .drawSettle => { i with settled := true }

/-- A non-settling event preserves due-ness: the only events that can
extinguish a due installment are payment and the §5.8 draw. -/
theorem due_preserved (i : Installment) (e : LifeEvent)
    (hdue : instDue i = true) (hpay : e ≠ .pay)
    (hdraw : e ≠ .drawSettle) :
    instDue (applyEvent i e) = true := by
  have hdue' : (i.triggered && !i.settled) = true := hdue
  have ht : i.triggered = true := and_true_left hdue'
  have hs : i.settled = false := by
    have h2 := and_true_right hdue'
    cases hsett : i.settled with
    | false => rfl
    | true => simp [hsett] at h2
  cases e with
  | trigger => simp [instDue, applyEvent, hs]
  | suspend => exact hdue
  | shutdown => exact hdue
  | permCease => exact hdue
  | pay => exact absurd rfl hpay
  | drawSettle => exact absurd rfl hdraw

/-- **The lifecycle headline.** A due installment stays due through
any sequence of facility events that does not settle it — suspension,
shutdown, permanent cessation, further triggers — until it is paid or
drawn. This is §§5.3 and 5.5(c) as one induction: due-ness is sticky
in exactly the direction the document states, and in no other. -/
theorem due_persists (i : Installment) (es : List LifeEvent)
    (hdue : instDue i = true)
    (h : ∀ e ∈ es, e ≠ .pay ∧ e ≠ .drawSettle) :
    instDue (es.foldl applyEvent i) = true := by
  induction es generalizing i with
  | nil => exact hdue
  | cons e es ih =>
    have he := h e (by simp)
    have htail : ∀ e' ∈ es, e' ≠ .pay ∧ e' ≠ .drawSettle :=
      fun e' he' => h e' (by simp [he'])
    simp only [List.foldl_cons]
    exact ih _ (due_preserved i e hdue he.1 he.2) htail

/-- §5.5(c), as a corollary with the document's own events named: a
due installment survives permanent cessation — and suspension and
shutdown — still due. -/
theorem due_survives_cessation (i : Installment)
    (hdue : instDue i = true) :
    instDue (applyEvent i .permCease) = true ∧
    instDue (applyEvent i .suspend) = true ∧
    instDue (applyEvent i .shutdown) = true :=
  ⟨due_preserved i .permCease hdue (by decide) (by decide),
   due_preserved i .suspend hdue (by decide) (by decide),
   due_preserved i .shutdown hdue (by decide) (by decide)⟩

/-- §5.5(d): an installment whose trigger has not occurred does not
become due by reason of cessation alone. -/
theorem untriggered_stays_unowed (i : Installment)
    (h : i.triggered = false) :
    instDue (applyEvent i .permCease) = false := by
  simp [instDue, applyEvent, h]

/-- The lifecycle in one concrete pass: a triggered, unsettled
installment is due after cessation; an untriggered one is not due
after the same event (§5.5(c) against §5.5(d)); and payment — not
cessation — is what extinguishes the first. -/
theorem lifecycle_examples :
    instDue (applyEvent ⟨true, false⟩ .permCease) = true ∧
    instDue (applyEvent ⟨false, false⟩ .permCease) = false ∧
    instDue (applyEvent ⟨true, false⟩ .pay) = false := by decide

/-- Installments are independent (§5.3: "each installment is due on
its trigger whether or not any other installment has been paid"):
due-ness is a function of the installment alone, so the same event
leaves two installments in different states exactly as their own
trigger and settlement facts dictate. -/
theorem installments_independent :
    instDue (applyEvent ⟨true, false⟩ .shutdown) = true ∧
    instDue (applyEvent ⟨false, true⟩ .shutdown) = false := by decide

/-- A fund ledger line: an installment together with the amounts
already paid into the Community Funds. -/
structure PayState where
  inst : Installment
  paidIn : Nat
deriving DecidableEq, Repr

/-- Facility events act on the installment; nothing in §§5.3–5.5 acts
on amounts already paid in — §5.5(b) is the absence of a clawback
transition, and the definition states that absence. -/
def applyPayEvent (p : PayState) (e : LifeEvent) : PayState :=
  { p with inst := applyEvent p.inst e }

/-- **§5.5(b).** Amounts already paid into a Community Fund remain the
fund's property through every facility event, permanent cessation
included: the paid-in total is invariant over arbitrary event
sequences. -/
theorem paidIn_invariant (p : PayState) (es : List LifeEvent) :
    (es.foldl applyPayEvent p).paidIn = p.paidIn := by
  induction es generalizing p with
  | nil => rfl
  | cons e es ih =>
    simp only [List.foldl_cons]
    exact ih _


/-! ## Stage 2, item 5 — monitor coverage and selection

The audit's classificatory item A3 observed that Stage 1's
`independentMonitoring` is an asserted Bool: nothing in the file ties
it to the monitoring the document actually assigns. This section
models the assignments. Article 7's limit families each carry a
verification route in §§8.1–8.3, and the coverage property — every
limit verified by someone other than the Operator — is proved of the
assignment, not asserted. The §8.2.2 selection protocol follows: a
small combinatorial statement about lists, in the same spirit. -/

/-- The Article 7 limit families, as modelled: noise (§7.1), water
(§7.2), energy (§7.3), generator operating windows (§7.4), and traffic
(§7.6, the optional section — included because it is in the modelled
template; a template without §7.6 has the four-element set and the
coverage proof is unchanged in shape). -/
inductive Limit where
  | noise
  | water
  | energy
  | generator
  | traffic
deriving DecidableEq, Repr

/-- Who verifies a limit, at the grain the document distinguishes: an
independent third party retained under Article 8, the Community
Party's own sampling channel (§8.3.4), or the Operator itself. -/
inductive Verifier where
  | independentLab
  | communitySampling
  | operatorSelf
deriving DecidableEq, Repr

/-- The document's verifier assignment. Noise goes to the Independent
Acoustician's testing (§§7.1.4, 8.2.1(a)); water and energy to the
Independent Verifier's metering (§§8.2.1(b), 8.3.1–8.3.3); generator
windows rest on operating logs the Monitor and the Committee have
access to (§8.3.3), reported quarterly (§8.4.1(c)); traffic counts are
taken by the method stated in Exhibit B and reported under §§7.6.3,
8.4.1. The last two assignments rest on §8.1's blanket rule rather
than a named verifier (see L25, L26): no limit is assigned to the
Operator — §8.1's "No obligation in Article 7 is monitored solely
by the Operator", as a table. -/
def verifier : Limit → Verifier
  | .noise => .independentLab
  | .water => .independentLab
  | .energy => .independentLab
  | .generator => .independentLab
  | .traffic => .independentLab

/-- **The §8.1 coverage property, proved of the assignment:** every
modelled Article 7 limit has a verifier other than the Operator. -/
theorem coverage_all (l : Limit) : verifier l ≠ .operatorSelf := by
  cases l <;> decide

/-- The limits §8.3.4 gives the Community Party a second, independent
channel for: its members or designated samplers may collect their own
samples and take their own measurements, the text naming sound
readings and water samples expressly — and naming nothing else.
Energy is therefore NOT carried here: §8.3.4 names no energy
measurement, and the energy limit's verification rests on the
Independent Verifier's metering and report review (§§8.2.1(b),
8.3.1–8.3.3), not on independent community sampling. An earlier
version carried energy on the section's general "their own
measurements" phrase; that reading was withdrawn at the 2026-12-20
second review so the model's claims stay anchored to what the text
names (see L24). Generator windows and traffic are not within
§8.3.4 on any reading. -/
def samplingCovers : Limit → Bool
  | .noise => true
  | .water => true
  | .energy => false
  | .generator => false
  | .traffic => false

/-- Every limit §8.3.4 covers has *two* independent channels: the
Monitor's, and the Community Party's own sampling. -/
theorem two_channels (l : Limit) (h : samplingCovers l = true) :
    verifier l = .independentLab := by
  cases l with
  | noise => rfl
  | water => rfl
  | energy => simp [samplingCovers] at h
  | generator => simp [samplingCovers] at h
  | traffic => simp [samplingCovers] at h

/-- The honest re-scoping of Stage 1's flag: `independentMonitoring`
remains an input field of the `Agreement` record — the record predates
the assignment model — but for the GNA instance it is no longer a bare
assertion. It is paired here with the derived coverage fact that
justifies it: the template's Article 8 assignment, as modelled, leaves
no limit to the Operator. (The NAACP instance has no Article 8 and no
assignment in this model; its field stays false, as Stage 1 had it.) -/
theorem gna_monitoring_justified :
    gnaTemplate.independentMonitoring = true ∧
    (∀ l : Limit, verifier l ≠ .operatorSelf) :=
  ⟨rfl, coverage_all⟩

/-! ### The selection protocol (§8.2.2)

The Oversight Committee selects the Monitor from a list of not fewer
than three qualified firms; the Operator may strike not more than one,
for a stated conflict of interest, in writing; the Committee's
selection among the remaining firms is final; and the Operator "shall
not select, direct, or dismiss" the Monitor. Firms are modelled as
natural-number identifiers; the list is the committee's list. -/

/-- A candidate firm, by identifier. -/
abbrev Firm := Nat

/-- Removing the first occurrence of a struck firm from the list —
the Operator's one strike, as a function. -/
def removeOne (x : Firm) : List Firm → List Firm
  | [] => []
  | y :: ys => if y = x then ys else y :: removeOne x ys

/-- A strike removes at most one firm: the remainder is never shorter
than the list minus one, whatever is struck. -/
theorem removeOne_length_ge (x : Firm) (xs : List Firm) :
    xs.length - 1 ≤ (removeOne x xs).length := by
  induction xs with
  | nil => simp [removeOne]
  | cons y ys ih =>
    simp only [removeOne]
    by_cases hyx : y = x
    · rw [if_pos hyx]
      simp only [List.length_cons]
      omega
    · rw [if_neg hyx]
      simp only [List.length_cons]
      omega

/-- Membership survives removal of a different firm: everything in
the remainder was in the list. -/
theorem mem_of_mem_removeOne {x y : Firm} {xs : List Firm}
    (h : y ∈ removeOne x xs) : y ∈ xs := by
  induction xs with
  | nil => simp [removeOne] at h
  | cons z zs ih =>
    simp only [removeOne] at h
    by_cases hzx : z = x
    · rw [if_pos hzx] at h
      exact List.mem_cons_of_mem z h
    · rw [if_neg hzx] at h
      cases List.mem_cons.mp h with
      | inl heq =>
        rw [heq]
        exact List.mem_cons_self
      | inr h' => exact List.mem_cons_of_mem z (ih h')

/-- On a list of distinct firms, the struck firm is really gone: it
does not survive its own strike through a duplicate. (The document's
list is a list of firms; distinctness is the model's reading of that,
recorded in the ledger.) -/
theorem not_mem_removeOne_self (xs : List Firm) (h : xs.Nodup)
    (x : Firm) : x ∉ removeOne x xs := by
  induction xs with
  | nil => simp [removeOne]
  | cons y ys ih =>
    simp only [removeOne]
    rw [List.nodup_cons] at h
    obtain ⟨hyn, hnd⟩ := h
    by_cases hyx : y = x
    · rw [if_pos hyx]
      intro hmem
      rw [← hyx] at hmem
      exact hyn hmem
    · rw [if_neg hyx]
      simp only [List.mem_cons]
      intro hmem
      cases hmem with
      | inl heq => exact hyx heq.symm
      | inr hmem => exact ih hnd hmem

/-- **Bounded interference, existence form:** whatever single firm
the Operator strikes from a list of three or more, a selection remains
for the Committee to make. The strike cannot empty the list, so it
cannot veto the appointment. -/
theorem committee_can_always_select (xs : List Firm)
    (h3 : 3 ≤ xs.length) (struck : Firm) :
    ∃ sel, sel ∈ removeOne struck xs := by
  have h2 : 2 ≤ (removeOne struck xs).length := by
    have h := removeOne_length_ge struck xs
    omega
  cases hrem : removeOne struck xs with
  | nil => simp [hrem] at h2
  | cons z zs =>
    exact ⟨z, List.mem_cons_self⟩

/-- **Bounded interference, content form:** any selection the
Committee makes from the post-strike remainder is a firm from its own
list, is not the struck firm, and was chosen from at least two
remaining candidates. The Operator's total influence on the outcome is
the removal of at most one name — it cannot select (§8.2.2's "shall
not select, direct, or dismiss" holds of the protocol's shape: the
only operator input is the strike, and every conclusion above is
quantified over all strikes). -/
theorem committee_selection_final (xs : List Firm)
    (h3 : 3 ≤ xs.length) (hnd : xs.Nodup) (struck sel : Firm)
    (hsel : sel ∈ removeOne struck xs) :
    sel ∈ xs ∧ sel ≠ struck ∧
    2 ≤ (removeOne struck xs).length := by
  have h2 : 2 ≤ (removeOne struck xs).length := by
    have h := removeOne_length_ge struck xs
    omega
  have hne : sel ≠ struck := by
    intro heq
    rw [heq] at hsel
    exact not_mem_removeOne_self xs hnd struck hsel
  exact ⟨mem_of_mem_removeOne hsel, hne, h2⟩

/-! ## Axioms audit

Every headline result, checked at build time. Standard axioms only
(`propext`, `Classical.choice`, `Quot.sound`) are acceptable; anything else
would be named here and the stage would not be done. -/

#print axioms gna_all_six
#print axioms naacp_features
#print axioms step_phase
#print axioms suggestion_box
#print axioms naacp_cannot_halt
#print axioms arbiter_necessity
#print axioms draw_is_community
#print axioms entitlement_branch_fires
#print axioms no_cure_branch_fires
#print axioms draw_branch_fires
#print axioms transfer_features
#print axioms transfer_reachable
#print axioms mat_a_noise
#print axioms mat_e_fires
#print axioms mat_f_fires
#print axioms mat_h_fires
#print axioms not_mat_fm_cessation
#print axioms first_breach_curable
#print axioms third_repeat_incurable
#print axioms draw_precedes_materiality
#print axioms draw_decom_plan_defeats
#print axioms material_residue_judgment
#print axioms material_residue_state
#print axioms unpaid30_case
#print axioms derived_entitlement
#print axioms derived_halt
#print axioms attempt_without_assumption
#print axioms effective_transfer_features
#print axioms void_transfer_entitles
#print axioms release_fires_when_all_hold
#print axioms no_release_no_assumption
#print axioms no_release_security_short
#print axioms no_release_uncured_breach
#print axioms no_release_unsigned
#print axioms operating_covered
#print axioms no_commence_unposted
#print axioms swap_never_gaps
#print axioms no_retire_before_acceptance
#print axioms decrease_is_community
#print axioms ratchet_monotone
#print axioms gov_invariant
#print axioms conversion_fires
#print axioms vacancy_cycle_fires
#print axioms committee_act_floor
#print axioms committee_act_needs_quorum
#print axioms disbursement_floor
#print axioms disbursement_large_closed_invalid
#print axioms operator_preserves_governance
#print axioms removal_only_by_selecting
#print axioms art4_universality
#print axioms step2_phase
#print axioms suggestion_box2
#print axioms arbiter_necessity2
#print axioms step2_drawPay_actor
#print axioms step2_drawDecom_actor
#print axioms pay_draw_leaves_decom
#print axioms decom_draw_leaves_pay
#print axioms pay_draw_fires_without_decom_security
#print axioms decom_draw_fires
#print axioms derived_entitlement2
#print axioms derived_halt2
#print axioms pay_draw_only
#print axioms decom_draw_only
#print axioms instruments_disjoint
#print axioms step2_decom_draw_to_step1
#print axioms step2_pay_draw_to_step1
#print axioms step1_draw_splits
#print axioms due_persists
#print axioms due_survives_cessation
#print axioms untriggered_stays_unowed
#print axioms paidIn_invariant
#print axioms coverage_all
#print axioms two_channels
#print axioms gna_monitoring_justified
#print axioms removeOne_length_ge
#print axioms not_mem_removeOne_self
#print axioms committee_can_always_select
#print axioms committee_selection_final
