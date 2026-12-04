import LeanVerify.Transitions
namespace LeanVerify
def chirmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chirmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
