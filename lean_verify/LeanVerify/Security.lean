import LeanVerify.Invariants
namespace LeanVerify
theorem mausamledger_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : mausamledger_aiExecute st n c sig = none := by
  simp [mausamledger_aiExecute, hP]

theorem mausamledger_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    mausamledger_aiExecute st n c false = none := by
  simp [mausamledger_aiExecute]

theorem mausamledger_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : mausamledger_aiExecute st n c sig = none := by
  unfold mausamledger_aiExecute
  rw [hSeen]
  simp
end LeanVerify
