import LeanVerify.Transitions
namespace LeanVerify
def sentisSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sentisMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
