import LeanVerify.Invariants
namespace LeanVerify
theorem telecomledger_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : telecomledger_aiExecute st n c sig = none := by
  simp [telecomledger_aiExecute, hP]

theorem telecomledger_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    telecomledger_aiExecute st n c false = none := by
  simp [telecomledger_aiExecute]

theorem telecomledger_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : telecomledger_aiExecute st n c sig = none := by
  unfold telecomledger_aiExecute
  rw [hSeen]
  simp
end LeanVerify
