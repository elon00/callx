import LeanVerify.Transitions
namespace LeanVerify
def callxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= callxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
