import LeanVerify.Correctness
namespace LeanVerify
def lensgraphInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lensgraphMint lensgraphInit 2 (2 * lensgraphUnitCostWei)).isSome = true := by decide
example : lensgraphMint { lensgraphInit with locked := 2 } 1 lensgraphUnitCostWei = none := by decide
example : lensgraphAcceptOwner lensgraphInit 0 = none := by decide
end LeanVerify
