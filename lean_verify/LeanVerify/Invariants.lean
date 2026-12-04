import LeanVerify.Transitions
namespace LeanVerify
def devgateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= devgateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
