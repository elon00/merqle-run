-- Grounded in merqle-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def merqle_runUnitCostWei : Nat := 100000
def merqle_runMaxCap : Nat := 10000
def merqle_runDecimals : Nat := 18
inductive MerqleRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
