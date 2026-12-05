import LeanVerify.Invariants
namespace LeanVerify
theorem wraith_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wraithMint st amt val = none := by
  simp [wraithMint, hLock]

theorem wraith_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wraithUnitCostWei) : wraithMint st amt val = none := by
  unfold wraithMint
  simp [Nat.not_le_of_lt hUnder]

theorem wraith_zero_owner_rejected (st : ContractState) :
    wraithAcceptOwner st 0 = none := by
  simp [wraithAcceptOwner]
end LeanVerify
