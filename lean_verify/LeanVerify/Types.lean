-- Grounded in factora (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def factoraUnitCostWei : Nat := 100000
def factoraMaxCap : Nat := 10000
def factoraDecimals : Nat := 18
inductive FactoraErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
