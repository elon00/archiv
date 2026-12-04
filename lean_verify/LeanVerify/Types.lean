-- Grounded in archiv (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def archivUnitCostWei : Nat := 1
def archivMaxCap : Nat := 10000
def archivDecimals : Nat := 9
inductive ArchivErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
