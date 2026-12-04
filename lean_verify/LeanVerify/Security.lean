import LeanVerify.Invariants
namespace LeanVerify
theorem lensgraph_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lensgraphMint st amt val = none := by
  simp [lensgraphMint, hLock]

theorem lensgraph_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lensgraphUnitCostWei) : lensgraphMint st amt val = none := by
  unfold lensgraphMint
  simp [Nat.not_le_of_lt hUnder]

theorem lensgraph_zero_owner_rejected (st : ContractState) :
    lensgraphAcceptOwner st 0 = none := by
  simp [lensgraphAcceptOwner]
end LeanVerify
