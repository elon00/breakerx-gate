import LeanVerify.Transitions
namespace LeanVerify
def breakerx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= breakerx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
