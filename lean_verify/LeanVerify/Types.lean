-- Grounded in trace (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def traceUnitCostWei : Nat := 1
def traceMaxCap : Nat := 10000
def traceDecimals : Nat := 9
inductive TraceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
