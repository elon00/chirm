import LeanVerify.Correctness
namespace LeanVerify
def chirmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chirmMint chirmInit 2 (2 * chirmUnitCostWei)).isSome = true := by decide
example : chirmMint { chirmInit with locked := 2 } 1 chirmUnitCostWei = none := by decide
example : chirmAcceptOwner chirmInit 0 = none := by decide
end LeanVerify
