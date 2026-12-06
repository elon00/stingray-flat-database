-- Grounded in stingray-flat-database (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stingray_flat_databaseUnitCostWei : Nat := 100000
def stingray_flat_databaseMaxCap : Nat := 10000
def stingray_flat_databaseDecimals : Nat := 18
inductive StingrayFlatDatabaseErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
