import LeanVerify.Transitions
namespace LeanVerify
def merqle_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= merqle_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
