import LeanVerify.Transitions
namespace LeanVerify
def questxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= questxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
