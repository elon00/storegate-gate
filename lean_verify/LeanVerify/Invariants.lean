import LeanVerify.Transitions
namespace LeanVerify
def storegate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= storegate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
