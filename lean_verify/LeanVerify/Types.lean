-- Grounded in lensgraph (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lensgraphUnitCostWei : Nat := 100000
def lensgraphMaxCap : Nat := 10000
def lensgraphDecimals : Nat := 18
inductive LensgraphErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
