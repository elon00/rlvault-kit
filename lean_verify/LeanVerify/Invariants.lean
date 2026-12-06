import LeanVerify.Transitions
namespace LeanVerify
def rlvault_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rlvault_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
