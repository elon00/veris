import LeanVerify.Transitions
namespace LeanVerify
def verisSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= verisMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
