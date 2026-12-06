import LeanVerify.Invariants
namespace LeanVerify
theorem new_zealand_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : new_zealand_sovereign_aiExecute st n c sig = none := by
  simp [new_zealand_sovereign_aiExecute, hP]

theorem new_zealand_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    new_zealand_sovereign_aiExecute st n c false = none := by
  simp [new_zealand_sovereign_aiExecute]

theorem new_zealand_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : new_zealand_sovereign_aiExecute st n c sig = none := by
  unfold new_zealand_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
