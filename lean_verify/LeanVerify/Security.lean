import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_chips_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : qmoosa_chipsExecute st n c sig = none := by
  simp [qmoosa_chipsExecute, hP]

theorem qmoosa_chips_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    qmoosa_chipsExecute st n c false = none := by
  simp [qmoosa_chipsExecute]

theorem qmoosa_chips_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : qmoosa_chipsExecute st n c sig = none := by
  unfold qmoosa_chipsExecute
  rw [hSeen]
  simp
end LeanVerify
