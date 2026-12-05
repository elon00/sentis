import LeanVerify.Correctness
namespace LeanVerify
def sentisInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sentisMint sentisInit 2 (2 * sentisUnitCostWei)).isSome = true := by decide
example : sentisMint { sentisInit with locked := 2 } 1 sentisUnitCostWei = none := by decide
example : sentisAcceptOwner sentisInit 0 = none := by decide
end LeanVerify
