import LeanVerify.Correctness
namespace LeanVerify
def schrodinger_superposition_txInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (schrodinger_superposition_txMint schrodinger_superposition_txInit 2 (2 * schrodinger_superposition_txUnitCostWei)).isSome = true := by decide
example : schrodinger_superposition_txMint { schrodinger_superposition_txInit with locked := 2 } 1 schrodinger_superposition_txUnitCostWei = none := by decide
example : schrodinger_superposition_txAcceptOwner schrodinger_superposition_txInit 0 = none := by decide
end LeanVerify
