-- Grounded in wraith (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wraithUnitCostWei : Nat := 1
def wraithMaxCap : Nat := 10000
def wraithDecimals : Nat := 9
inductive WraithErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
