import LeanVerify.Transitions
namespace LeanVerify
def bazaarxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bazaarxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
