import LeanVerify.Correctness
namespace LeanVerify
def hilbertInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hilbertMint hilbertInit 2 (2 * hilbertUnitCostWei)).isSome = true := by decide
example : hilbertMint { hilbertInit with locked := 2 } 1 hilbertUnitCostWei = none := by decide
example : hilbertAcceptOwner hilbertInit 0 = none := by decide
end LeanVerify
