# Refactorable numbers in Lean 4: density zero, no three consecutive (with Ljunggren's x² + 1 = 2y⁴), and Zelinsky's Conjecture 32

Author: Sky ([@ChironTheCentaur](https://github.com/ChironTheCentaur)). Standalone package, 2026-11-27.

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

These are, token for token, the statements of `RefactorableNumber.refactorable_hasDensity_zero`,
`RefactorableNumber.no_three_consecutive_refactorable` and `RefactorableNumber.zelinsky_refactorable_progression_conjecture`
in google-deepmind/formal-conjectures (`FormalConjectures/Wikipedia/RefactorableNumber.lean`, commit `ea8e3e19`, where
the proofs are `sorry`). formal-conjectures is on another Lean toolchain and cannot be imported, so `Nat.IsRefactorable`,
`Set.partialDensity` and `Set.HasDensity` are copied verbatim into `RefactorableFC/Defs.lean`, and the statements are
checked by text (`controls/refactorable_fc_fidelity.py`). No hypothesis: no RH, no GRH. Do not import this package
together with formal-conjectures.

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

```
python3 check.py
```

It runs `lake exe cache get` and `lake build` (every module), then:

* `AxiomAudit.lean`: 37 `#print axioms` lines. PASS needs every one to report only standard axioms, and the
  set of reported names to equal the set listed.
* `PlantedSorry.lean`: a planted `sorry` that the audit must report as `sorryAx`, so the audit is shown able to fail.
* `controls/RefactorableFCPlant.lean`: false variants that must fail at exactly lines 6, 10, 13, 30, 35, 46 and 50
  (density 1; `n < n₀`; 10 refactorable; Ljunggren faked by `rfl`; a gap of 3; the sieve table with a survivor
  dropped, which `decide +kernel` refuses; Ljunggren without 239), beside the true statements and formal-conjectures'
  own two `test` lemmas, which must be accepted.
* `MANIFEST.sha256`: every checked file hashes to the shipped bytes.

It writes `CHECK_RESULT.json` and exits 0 only on PASS.

On Windows, clone with `git clone -c core.autocrlf=false ...` when checking a pinned older commit; `main` carries a
.gitattributes that keeps exact bytes.

Statement fidelity against formal-conjectures itself (needs a clone of it):

```
git clone https://github.com/google-deepmind/formal-conjectures FC
git -C FC checkout ea8e3e198ded6fc73efb7f5653b74b28ac4ae1a8
python3 -I controls/refactorable_fc_fidelity.py FC --self-test
```
