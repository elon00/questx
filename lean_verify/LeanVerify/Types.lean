-- Grounded in questx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def questxUnitCostWei : Nat := 1
def questxMaxCap : Nat := 10000
def questxDecimals : Nat := 9
inductive QuestxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
