-- Grounded in polish (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def polishUnitCostWei : Nat := 1
def polishMaxCap : Nat := 10000
def polishDecimals : Nat := 9
inductive PolishErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
