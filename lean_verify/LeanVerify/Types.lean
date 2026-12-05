-- Grounded in breakerx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def breakerx_gateUnitCostWei : Nat := 100000
def breakerx_gateMaxCap : Nat := 10000
def breakerx_gateDecimals : Nat := 18
inductive BreakerxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
