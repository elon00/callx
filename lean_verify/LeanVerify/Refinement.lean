import LeanVerify.Correctness
namespace LeanVerify
def callxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (callxMint callxInit 2 (2 * callxUnitCostWei)).isSome = true := by decide
example : callxMint { callxInit with locked := 2 } 1 callxUnitCostWei = none := by decide
example : callxAcceptOwner callxInit 0 = none := by decide
end LeanVerify
