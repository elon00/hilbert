import LeanVerify.Transitions
namespace LeanVerify
def hilbertSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hilbertMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
