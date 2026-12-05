-- Grounded in sentis (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sentisUnitCostWei : Nat := 1
def sentisMaxCap : Nat := 10000
def sentisDecimals : Nat := 9
inductive SentisErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
