module

public import RefactorableFC.Ljunggren.Main



/-!
# No three consecutive refactorable numbers, unconditionally

formal-conjectures' `no_three_consecutive_refactorable` (`ea8e3e19`), statement copied token for token, proved by
discharging the Ljunggren hypothesis of `no_three_consecutive_refactorable_of_ljunggren` with
`LjunggrenProof.ljunggren` (Luo–Lin's elementary proof, `RefactorableFC/Ljunggren/`).
-/

@[expose] public section

namespace RefactorableFC

/-- **Zelinsky's Theorem (2002)**: three consecutive integers cannot all be refactorable. -/
theorem no_three_consecutive_refactorable (n : ℕ) :
    ¬ (n.IsRefactorable ∧ (n + 1).IsRefactorable ∧ (n + 2).IsRefactorable) := by
  exact no_three_consecutive_refactorable_of_ljunggren LjunggrenProof.ljunggren n

end RefactorableFC
