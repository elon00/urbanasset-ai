import LeanVerify.Invariants
namespace LeanVerify
theorem urbanasset_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : urbanasset_aiExecute st n c sig = none := by
  simp [urbanasset_aiExecute, hP]

theorem urbanasset_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    urbanasset_aiExecute st n c false = none := by
  simp [urbanasset_aiExecute]

theorem urbanasset_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : urbanasset_aiExecute st n c sig = none := by
  unfold urbanasset_aiExecute
  rw [hSeen]
  simp
end LeanVerify
