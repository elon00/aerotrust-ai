import LeanVerify.Invariants
namespace LeanVerify
theorem aerotrust_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : aerotrust_aiExecute st n c sig = none := by
  simp [aerotrust_aiExecute, hP]

theorem aerotrust_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    aerotrust_aiExecute st n c false = none := by
  simp [aerotrust_aiExecute]

theorem aerotrust_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : aerotrust_aiExecute st n c sig = none := by
  unfold aerotrust_aiExecute
  rw [hSeen]
  simp
end LeanVerify
