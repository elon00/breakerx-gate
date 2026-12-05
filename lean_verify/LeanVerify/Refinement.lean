import LeanVerify.Correctness
namespace LeanVerify
def breakerx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (breakerx_gateMint breakerx_gateInit 2 (2 * breakerx_gateUnitCostWei)).isSome = true := by decide
example : breakerx_gateMint { breakerx_gateInit with locked := 2 } 1 breakerx_gateUnitCostWei = none := by decide
example : breakerx_gateAcceptOwner breakerx_gateInit 0 = none := by decide
end LeanVerify
