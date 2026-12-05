import LeanVerify.Transitions
namespace LeanVerify
def yieldzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= yieldzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
