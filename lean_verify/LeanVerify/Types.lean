-- Grounded in yieldz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def yieldzUnitCostWei : Nat := 1
def yieldzMaxCap : Nat := 10000
def yieldzDecimals : Nat := 9
inductive YieldzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
