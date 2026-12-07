-- Grounded in schrodinger-superposition-tx (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def schrodinger_superposition_txUnitCostWei : Nat := 100000
def schrodinger_superposition_txMaxCap : Nat := 10000
def schrodinger_superposition_txDecimals : Nat := 18
inductive SchrodingerSuperpositionTxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
