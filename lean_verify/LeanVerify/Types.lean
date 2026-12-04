-- Grounded in forgex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def forgexUnitCostWei : Nat := 1
def forgexMaxCap : Nat := 10000
def forgexDecimals : Nat := 9
inductive ForgexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
