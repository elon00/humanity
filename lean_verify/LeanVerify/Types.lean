-- Grounded in humanity (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def humanityUnitCostWei : Nat := 100000
def humanityMaxCap : Nat := 10000
def humanityDecimals : Nat := 18
inductive HumanityErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
