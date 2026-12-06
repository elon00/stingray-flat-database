import LeanVerify.Transitions
namespace LeanVerify
def stingray_flat_databaseSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stingray_flat_databaseMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
