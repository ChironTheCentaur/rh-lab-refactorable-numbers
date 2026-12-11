# Refactorable numbers in Lean 4: density zero, no three consecutive (with Ljunggren's x² + 1 = 2y⁴), and Zelinsky's Conjecture 32

Author: Skyler Niedzielski ([@ChironTheCentaur](https://github.com/ChironTheCentaur)). Standalone package, 2026-11-27.

> **AI disclosure.** The Lean proofs and this package were written with AI assistance (Claude, by Anthropic), under
> the author's direction. The results are listed only because the Lean kernel checks them here and `#print axioms`
> shows nothing beyond Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

## The theorems

A positive integer n is refactorable (a tau number) if its number of divisors d(n) divides n.

```lean
theorem RefactorableFC.refactorable_hasDensity_zero :
    {n : ℕ | n.IsRefactorable}.HasDensity 0

theorem RefactorableFC.no_three_consecutive_refactorable (n : ℕ) :
    ¬ (n.IsRefactorable ∧ (n + 1).IsRefactorable ∧ (n + 2).IsRefactorable)

theorem RefactorableFC.zelinsky_refactorable_progression_conjecture :
    ∀ m n₀ : ℕ, 1 ≤ m → n₀.IsRefactorable →
      ∃ n : ℕ, n₀ < n ∧ n.IsRefactorable ∧ n ≡ n₀ [MOD m]

-- RefactorableFC.Ljunggren : Prop := ∀ x y : ℕ, x ^ 2 + 1 = 2 * y ^ 4 → x = 1 ∨ x = 239
theorem RefactorableFC.LjunggrenProof.ljunggren : RefactorableFC.Ljunggren
```

1. **Density zero** (Kennedy–Cooper 1990).
2. **No three consecutive refactorable numbers** (Zelinsky 2002). Zelinsky's proof reduces it to Ljunggren's theorem
   that x² + 1 = 2y⁴ has only the positive solutions (1, 1) and (239, 13). This package also proves **Ljunggren's
   theorem**, following the elementary proof of M. Luo and L. Lin (Proc. Amer. Math. Soc. 154 (2026) 989–996), so
   the no-three theorem has no hypothesis.
3. **Zelinsky's Conjecture 32**: every arithmetic progression containing a refactorable number contains infinitely
   many. Proof: take a prime q ≡ 1 (mod m) with q > n₀ and n = n₀ q^(q−1).

These reproduce the statements of `RefactorableNumber.refactorable_hasDensity_zero`,
`RefactorableNumber.no_three_consecutive_refactorable`, and `RefactorableNumber.zelinsky_refactorable_progression_conjecture`
in `google-deepmind/formal-conjectures` (`FormalConjectures/Wikipedia/RefactorableNumber.lean`, commit `ea8e3e19`, where
the proofs are `sorry`). Because `formal-conjectures` targets a different Lean toolchain and cannot be imported here,
`Nat.IsRefactorable`, `Set.partialDensity`, and `Set.HasDensity` are copied verbatim into `RefactorableFC/Defs.lean`.

Statement-checking scope (separating the Palomar Comparator run from the upstream comparison):
* **Palomar Comparator (`Palomar/comparator.json`):** mechanically compares exactly **two** declarations between
  `Palomar/Challenge.lean` and `Palomar/Solution.lean` — `RefactorableNumber.refactorable_hasDensity_zero` and
  `RefactorableNumber.no_three_consecutive_refactorable` (the two theorems submitted for Palomar registration in
  `Palomar/formalization.yaml`; Conjecture 32 is intentionally excluded from `Palomar/comparator.json` because prior
  Lean proof credit belongs to `GuillaumeBAUD-coder/open-math-agents#483`). Comparator checks `Palomar/Challenge.lean`
  against `Palomar/Solution.lean` and does not fetch or compare upstream `formal-conjectures` files directly.
* **Upstream statement-matching basis (all three statements, including Conjecture 32):** the token-for-token comparison
  of all three statements (including `RefactorableFC.zelinsky_refactorable_progression_conjecture`) and supporting
  definitions against pinned upstream commit `ea8e3e19` was performed in the self-assessed pre-Palomar revision
  (`1d1d800bc7`) using the historical text-comparison script `refactorable_fc_fidelity.py` together with direct
  inspection of `RefactorableFC/Defs.lean`, `RefactorableFC/Density.lean`, `RefactorableFC/NoThreeFC.lean`, and
  `RefactorableFC/Zelinsky.lean`. Separately, `AxiomAudit.lean` verifies at this revision that all 37 audited
  declarations (including `RefactorableFC.zelinsky_refactorable_progression_conjecture`) depend only on standard Lean
  axioms (`propext`, `Classical.choice`, `Quot.sound`).

No hypothesis: no RH, no GRH. Do not import this package together with `formal-conjectures`.

## Other Lean work we know of (searched 2026-11-26 and 2026-11-27)

| where | what it has |
|---|---|
| google-deepmind/formal-conjectures `Wikipedia/RefactorableNumber.lean` | the three statements, proofs `sorry`, no `formal_proof` link |
| [GuillaumeBAUD-coder/open-math-agents, pull request 483](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/483) (opened 2026-11-26 23:03 UTC) | **a Lean proof of Conjecture 32 in formal-conjectures' wording, with the same construction, earlier than ours**. Credit for the first Lean proof of Conjecture 32 belongs there. |
| GitHub code search (`IsRefactorable`, `refactorable`, `tau_number`, `Ljunggren`, `"2 * y ^ 4"`, Lean) and the open-math-agents pull-request heads | no Lean proof of density zero, of no-three, or of Ljunggren's x² + 1 = 2y⁴ found |
| this package | formal-conjectures' exact statements and Ljunggren's theorem, proved |

GitHub code search covers default branches only. "None found" is a search result with those limits, not proof that
nothing exists.

## What is in the package

The import closure of the results, 24 modules (4667 lines of Lean) under their original module names.
Only Mathlib (pinned at `56a005855ea17e0b0958f73ec801ae140b0a1679`) is fetched at build time. Source commit: `a1a56ef4909fce4ec28e012106b41bac1c082640`.

## Verify it

At this submitted revision:

```
python3 check.py
```

It verifies every file listed in `MANIFEST.sha256` against the shipped bytes, runs `lake exe cache get` and
`lake build` (every module in the build closure), and runs `lake env lean AxiomAudit.lean`:

* `AxiomAudit.lean`: 37 `#print axioms` lines matching `AUDIT.txt`. PASS requires every listed declaration to
  report only standard axioms (`propext`, `Classical.choice`, `Quot.sound`) and the set of reported names to equal
  the set listed.
* `MANIFEST.sha256`: every shipped Lean source, audit, Palomar packaging, and Lake manifest/toolchain file hashes
  to the committed bytes.

It writes `CHECK_RESULT.json` and exits 0 only on PASS. On Windows, clone with `git clone -c core.autocrlf=false`
(or rely on `.gitattributes`) so line endings match `MANIFEST.sha256`.

### Historical negative-control & statement-fidelity checks

The earlier planted-`sorry` test (`PlantedSorry.lean`), negative-control mutation suite (`controls/`), and standalone
upstream text-comparison script (`refactorable_fc_fidelity.py`, which compared all three statements including
Zelinsky's Conjecture 32 against `google-deepmind/formal-conjectures` @ `ea8e3e19`) were executed at the historical
pre-Palomar standalone commit `1d1d800bc7` of this repository. Those intentionally failing Lean control files were
removed when packaging this repository for Palomar Registry so the submitted tree contains no planted `sorry` or broken
control modules; in this revision, `Palomar/comparator.json` mechanically checks the two registered declarations
(`RefactorableNumber.refactorable_hasDensity_zero` and `RefactorableNumber.no_three_consecutive_refactorable`) between
`Palomar/Challenge.lean` and `Palomar/Solution.lean`.
