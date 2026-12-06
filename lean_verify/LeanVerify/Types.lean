-- Grounded in storegate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def storegate_gateUnitCostWei : Nat := 100000
def storegate_gateMaxCap : Nat := 10000
def storegate_gateDecimals : Nat := 18
inductive StoregateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
