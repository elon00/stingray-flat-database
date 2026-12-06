import LeanVerify.Security
namespace LeanVerify
theorem stingray_flat_database_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : stingray_flat_databaseMint st amt val = some st') :
    st'.totalSupply <= stingray_flat_databaseMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold stingray_flat_databaseMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem stingray_flat_database_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : stingray_flat_databaseMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold stingray_flat_databaseMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
