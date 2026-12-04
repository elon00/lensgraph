import LeanVerify.Transitions
namespace LeanVerify
def lensgraphSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lensgraphMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
