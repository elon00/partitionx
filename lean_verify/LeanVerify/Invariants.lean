import LeanVerify.Transitions
namespace LeanVerify
def partitionxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= partitionxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
