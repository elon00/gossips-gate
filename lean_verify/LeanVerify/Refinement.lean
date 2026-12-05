import LeanVerify.Correctness
namespace LeanVerify
def gossips_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gossips_gateMint gossips_gateInit 2 (2 * gossips_gateUnitCostWei)).isSome = true := by decide
example : gossips_gateMint { gossips_gateInit with locked := 2 } 1 gossips_gateUnitCostWei = none := by decide
example : gossips_gateAcceptOwner gossips_gateInit 0 = none := by decide
end LeanVerify
