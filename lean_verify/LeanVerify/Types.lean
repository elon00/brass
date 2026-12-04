-- Grounded in brass (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def brassUnitCostWei : Nat := 1
def brassMaxCap : Nat := 10000
def brassDecimals : Nat := 9
inductive BrassErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
