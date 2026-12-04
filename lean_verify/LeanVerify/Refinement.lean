import LeanVerify.Correctness
namespace LeanVerify
def questxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (questxMint questxInit 2 (2 * questxUnitCostWei)).isSome = true := by decide
example : questxMint { questxInit with locked := 2 } 1 questxUnitCostWei = none := by decide
example : questxAcceptOwner questxInit 0 = none := by decide
end LeanVerify
