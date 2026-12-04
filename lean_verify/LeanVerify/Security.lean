import LeanVerify.Invariants
namespace LeanVerify
theorem forgex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : forgexMint st amt val = none := by
  simp [forgexMint, hLock]

theorem forgex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * forgexUnitCostWei) : forgexMint st amt val = none := by
  unfold forgexMint
  simp [Nat.not_le_of_lt hUnder]

theorem forgex_zero_owner_rejected (st : ContractState) :
    forgexAcceptOwner st 0 = none := by
  simp [forgexAcceptOwner]
end LeanVerify
