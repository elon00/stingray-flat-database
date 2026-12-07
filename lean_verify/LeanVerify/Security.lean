import LeanVerify.Invariants
namespace LeanVerify
theorem stingray_flat_database_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stingray_flat_databaseMint st amt val = none := by
  simp [stingray_flat_databaseMint, hLock]

theorem stingray_flat_database_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stingray_flat_databaseUnitCostWei) : stingray_flat_databaseMint st amt val = none := by
  unfold stingray_flat_databaseMint
  simp [Nat.not_le_of_lt hUnder]

theorem stingray_flat_database_zero_owner_rejected (st : ContractState) :
    stingray_flat_databaseAcceptOwner st 0 = none := by
  simp [stingray_flat_databaseAcceptOwner]
end LeanVerify
