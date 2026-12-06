import LeanVerify.Invariants
namespace LeanVerify
theorem venezuela_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : venezuela_sovereign_aiExecute st n c sig = none := by
  simp [venezuela_sovereign_aiExecute, hP]

theorem venezuela_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    venezuela_sovereign_aiExecute st n c false = none := by
  simp [venezuela_sovereign_aiExecute]

theorem venezuela_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : venezuela_sovereign_aiExecute st n c sig = none := by
  unfold venezuela_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
