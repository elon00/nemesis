import LeanVerify.Transitions
namespace LeanVerify
def nemesisSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nemesisMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
