import LeanVerify.Transitions
namespace LeanVerify
def archivSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= archivMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
