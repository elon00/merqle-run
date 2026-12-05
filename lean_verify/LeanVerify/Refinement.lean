import LeanVerify.Correctness
namespace LeanVerify
def merqle_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (merqle_runMint merqle_runInit 2 (2 * merqle_runUnitCostWei)).isSome = true := by decide
example : merqle_runMint { merqle_runInit with locked := 2 } 1 merqle_runUnitCostWei = none := by decide
example : merqle_runAcceptOwner merqle_runInit 0 = none := by decide
end LeanVerify
