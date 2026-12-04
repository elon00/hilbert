-- Grounded in hilbert (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hilbertUnitCostWei : Nat := 1
def hilbertMaxCap : Nat := 10000
def hilbertDecimals : Nat := 9
inductive HilbertErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
