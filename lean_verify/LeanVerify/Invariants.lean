import LeanVerify.Transitions
namespace LeanVerify
def forgexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= forgexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
