import LeanVerify.State
namespace LeanVerify
def schrodinger_superposition_txMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * schrodinger_superposition_txUnitCostWei then none
  else if st.totalSupply + amount > schrodinger_superposition_txMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def schrodinger_superposition_txAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
