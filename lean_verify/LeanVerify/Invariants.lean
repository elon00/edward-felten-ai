import LeanVerify.Transitions
namespace LeanVerify
def edward_felten_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= edward_felten_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
