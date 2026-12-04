import LeanVerify.Correctness
namespace LeanVerify
def bazaarxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bazaarxMint bazaarxInit 2 (2 * bazaarxUnitCostWei)).isSome = true := by decide
example : bazaarxMint { bazaarxInit with locked := 2 } 1 bazaarxUnitCostWei = none := by decide
example : bazaarxAcceptOwner bazaarxInit 0 = none := by decide
end LeanVerify
