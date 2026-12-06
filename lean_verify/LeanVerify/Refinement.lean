import LeanVerify.Correctness
namespace LeanVerify
def storegate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (storegate_gateMint storegate_gateInit 2 (2 * storegate_gateUnitCostWei)).isSome = true := by decide
example : storegate_gateMint { storegate_gateInit with locked := 2 } 1 storegate_gateUnitCostWei = none := by decide
example : storegate_gateAcceptOwner storegate_gateInit 0 = none := by decide
end LeanVerify
