import LeanVerify.Transitions
namespace LeanVerify
def schrodinger_superposition_txSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= schrodinger_superposition_txMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
