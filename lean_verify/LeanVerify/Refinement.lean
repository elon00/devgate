import LeanVerify.Correctness
namespace LeanVerify
def devgateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (devgateMint devgateInit 2 (2 * devgateUnitCostWei)).isSome = true := by decide
example : devgateMint { devgateInit with locked := 2 } 1 devgateUnitCostWei = none := by decide
example : devgateAcceptOwner devgateInit 0 = none := by decide
end LeanVerify
