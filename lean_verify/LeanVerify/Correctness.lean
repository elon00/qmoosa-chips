import LeanVerify.Security
namespace LeanVerify
theorem qmoosa_chips_exec_preserves_quota (st st' : NodeGuardState) (n c : Nat) (sig : Bool)
    (hOk : qmoosa_chipsExecute st n c sig = some st') :
    qmoosa_chipsWithinQuota st' ∧ st'.spent = st.spent + c := by
  unfold qmoosa_chipsExecute at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, not_or] at hCond
    injection hOk with hEq
    subst hEq
    exact ⟨Nat.le_of_not_lt hCond.2, rfl⟩
end LeanVerify
