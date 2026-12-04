import LeanVerify.Correctness
namespace LeanVerify
def brassInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (brassMint brassInit 2 (2 * brassUnitCostWei)).isSome = true := by decide
example : brassMint { brassInit with locked := 2 } 1 brassUnitCostWei = none := by decide
example : brassAcceptOwner brassInit 0 = none := by decide
end LeanVerify
