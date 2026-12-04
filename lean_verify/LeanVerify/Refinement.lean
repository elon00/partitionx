import LeanVerify.Correctness
namespace LeanVerify
def partitionxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (partitionxMint partitionxInit 2 (2 * partitionxUnitCostWei)).isSome = true := by decide
example : partitionxMint { partitionxInit with locked := 2 } 1 partitionxUnitCostWei = none := by decide
example : partitionxAcceptOwner partitionxInit 0 = none := by decide
end LeanVerify
