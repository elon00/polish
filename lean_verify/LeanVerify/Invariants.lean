import LeanVerify.Transitions
namespace LeanVerify
def polishSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= polishMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
