import Lean

-- Deliberately introduces sorryAx; must be rejected by axiom audit.
theorem bad_sorry : 1 + 1 = 2 := by
  sorry

#eval show Lean.MetaM Unit from do
  let axioms ← Lean.collectAxioms `bad_sorry
  if !axioms.isEmpty then
    throwError s!"REJECTED_SORRY_AXIOM: {axioms.toList}"
