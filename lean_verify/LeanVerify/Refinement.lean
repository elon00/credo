import LeanVerify.Correctness
namespace LeanVerify
def credoInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (credoMint credoInit 2 (2 * credoUnitCostWei)).isSome = true := by decide
example : credoMint { credoInit with locked := 2 } 1 credoUnitCostWei = none := by decide
example : credoAcceptOwner credoInit 0 = none := by decide
end LeanVerify
