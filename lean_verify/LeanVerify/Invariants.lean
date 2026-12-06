import LeanVerify.Transitions
namespace LeanVerify
def somnia_intent_routing_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_intent_routing_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
