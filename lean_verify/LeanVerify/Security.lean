import LeanVerify.Invariants
namespace LeanVerify
theorem edward_felten_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : edward_felten_aiMint st amt val = none := by
  simp [edward_felten_aiMint, hLock]

theorem edward_felten_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * edward_felten_aiUnitCostWei) : edward_felten_aiMint st amt val = none := by
  unfold edward_felten_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem edward_felten_ai_zero_owner_rejected (st : ContractState) :
    edward_felten_aiAcceptOwner st 0 = none := by
  simp [edward_felten_aiAcceptOwner]
end LeanVerify
