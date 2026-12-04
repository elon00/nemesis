import LeanVerify.Correctness
namespace LeanVerify
def nemesisInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nemesisMint nemesisInit 2 (2 * nemesisUnitCostWei)).isSome = true := by decide
example : nemesisMint { nemesisInit with locked := 2 } 1 nemesisUnitCostWei = none := by decide
example : nemesisAcceptOwner nemesisInit 0 = none := by decide
end LeanVerify
