import LeanVerify.Security
namespace LeanVerify
theorem schrodinger_superposition_tx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : schrodinger_superposition_txMint st amt val = some st') :
    st'.totalSupply <= schrodinger_superposition_txMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold schrodinger_superposition_txMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem schrodinger_superposition_tx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : schrodinger_superposition_txMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold schrodinger_superposition_txMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
