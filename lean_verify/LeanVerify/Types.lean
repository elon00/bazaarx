-- Grounded in bazaarx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bazaarxUnitCostWei : Nat := 100000
def bazaarxMaxCap : Nat := 10000
def bazaarxDecimals : Nat := 18
inductive BazaarxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
