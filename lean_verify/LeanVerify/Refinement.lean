import LeanVerify.Correctness
namespace LeanVerify
def humanityInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (humanityMint humanityInit 2 (2 * humanityUnitCostWei)).isSome = true := by decide
example : humanityMint { humanityInit with locked := 2 } 1 humanityUnitCostWei = none := by decide
example : humanityAcceptOwner humanityInit 0 = none := by decide
end LeanVerify
