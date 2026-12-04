-- Grounded in partitionx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def partitionxUnitCostWei : Nat := 100000
def partitionxMaxCap : Nat := 10000
def partitionxDecimals : Nat := 18
inductive PartitionxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
