import LeanVerify.Correctness
namespace LeanVerify
def forgexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (forgexMint forgexInit 2 (2 * forgexUnitCostWei)).isSome = true := by decide
example : forgexMint { forgexInit with locked := 2 } 1 forgexUnitCostWei = none := by decide
example : forgexAcceptOwner forgexInit 0 = none := by decide
end LeanVerify
