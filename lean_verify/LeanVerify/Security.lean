import LeanVerify.Invariants
namespace LeanVerify
theorem schrodinger_superposition_tx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : schrodinger_superposition_txMint st amt val = none := by
  simp [schrodinger_superposition_txMint, hLock]

theorem schrodinger_superposition_tx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * schrodinger_superposition_txUnitCostWei) : schrodinger_superposition_txMint st amt val = none := by
  unfold schrodinger_superposition_txMint
  simp [Nat.not_le_of_lt hUnder]

theorem schrodinger_superposition_tx_zero_owner_rejected (st : ContractState) :
    schrodinger_superposition_txAcceptOwner st 0 = none := by
  simp [schrodinger_superposition_txAcceptOwner]
end LeanVerify
