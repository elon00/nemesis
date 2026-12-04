-- Grounded in nemesis (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nemesisUnitCostWei : Nat := 100000
def nemesisMaxCap : Nat := 10000
def nemesisDecimals : Nat := 18
inductive NemesisErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
