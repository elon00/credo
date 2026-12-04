import LeanVerify.Transitions
namespace LeanVerify
def credoSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= credoMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
