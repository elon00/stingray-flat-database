import LeanVerify.Correctness
namespace LeanVerify
def stingray_flat_databaseInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stingray_flat_databaseMint stingray_flat_databaseInit 2 (2 * stingray_flat_databaseUnitCostWei)).isSome = true := by decide
example : stingray_flat_databaseMint { stingray_flat_databaseInit with locked := 2 } 1 stingray_flat_databaseUnitCostWei = none := by decide
example : stingray_flat_databaseAcceptOwner stingray_flat_databaseInit 0 = none := by decide
end LeanVerify
