import LeanVerify.Transitions
namespace LeanVerify
def interledger_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= interledger_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
