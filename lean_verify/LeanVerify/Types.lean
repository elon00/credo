-- Grounded in credo (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def credoUnitCostWei : Nat := 1
def credoMaxCap : Nat := 10000
def credoDecimals : Nat := 9
inductive CredoErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
