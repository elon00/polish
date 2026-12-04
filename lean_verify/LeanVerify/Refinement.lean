import LeanVerify.Correctness
namespace LeanVerify
def polishInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (polishMint polishInit 2 (2 * polishUnitCostWei)).isSome = true := by decide
example : polishMint { polishInit with locked := 2 } 1 polishUnitCostWei = none := by decide
example : polishAcceptOwner polishInit 0 = none := by decide
end LeanVerify
