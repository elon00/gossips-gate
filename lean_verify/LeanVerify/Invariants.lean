import LeanVerify.Transitions
namespace LeanVerify
def gossips_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gossips_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
