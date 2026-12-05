import LeanVerify.Correctness
namespace LeanVerify
def wraithInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wraithMint wraithInit 2 (2 * wraithUnitCostWei)).isSome = true := by decide
example : wraithMint { wraithInit with locked := 2 } 1 wraithUnitCostWei = none := by decide
example : wraithAcceptOwner wraithInit 0 = none := by decide
end LeanVerify
