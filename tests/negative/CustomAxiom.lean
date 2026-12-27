import Lean

-- Deliberately introduces an unproved custom axiom; must be rejected by axiom audit.
axiom fake_unproved_axiom : 1 + 1 = 3
theorem bad_custom_axiom : 1 + 1 = 3 := fake_unproved_axiom

#eval show Lean.MetaM Unit from do
  let axioms ← Lean.collectAxioms `bad_custom_axiom
  if !axioms.isEmpty then
    throwError s!"REJECTED_CUSTOM_AXIOM: {axioms.toList}"
