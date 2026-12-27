import Lean

-- Deliberately weakens target type signature; must be rejected by type-equality check.
theorem challenge_stmt : ∀ n : Nat, n + 0 = n := Nat.add_zero
theorem weakened_sol   : 0 + 0 = 0 := rfl

#eval show Lean.MetaM Unit from do
  let cInfo ← Lean.getConstInfo `challenge_stmt
  let sInfo ← Lean.getConstInfo `weakened_sol
  if cInfo.type != sInfo.type then
    throwError "REJECTED_TYPE_MISMATCH: sInfo.type != cInfo.type"
