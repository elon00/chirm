-- Grounded in chirm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chirmUnitCostWei : Nat := 1
def chirmMaxCap : Nat := 10000
def chirmDecimals : Nat := 9
inductive ChirmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
