import LeanVerify.Correctness
namespace LeanVerify
def edward_felten_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (edward_felten_aiMint edward_felten_aiInit 2 (2 * edward_felten_aiUnitCostWei)).isSome = true := by decide
example : edward_felten_aiMint { edward_felten_aiInit with locked := 2 } 1 edward_felten_aiUnitCostWei = none := by decide
example : edward_felten_aiAcceptOwner edward_felten_aiInit 0 = none := by decide
end LeanVerify
