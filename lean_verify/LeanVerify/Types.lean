-- Grounded in devgate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def devgateUnitCostWei : Nat := 100000
def devgateMaxCap : Nat := 10000
def devgateDecimals : Nat := 18
inductive DevgateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
