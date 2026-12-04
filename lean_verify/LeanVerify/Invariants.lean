import LeanVerify.Transitions
namespace LeanVerify
def factoraSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= factoraMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
