import LeanVerify.Transitions
namespace LeanVerify
def traceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= traceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
