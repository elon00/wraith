import LeanVerify.Transitions
namespace LeanVerify
def wraithSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wraithMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
