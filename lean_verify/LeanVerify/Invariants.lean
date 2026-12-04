import LeanVerify.Transitions
namespace LeanVerify
def brassSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= brassMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
