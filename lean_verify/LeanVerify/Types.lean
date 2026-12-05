-- Grounded in interledger-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def interledger_kitUnitCostWei : Nat := 100000
def interledger_kitMaxCap : Nat := 10000
def interledger_kitDecimals : Nat := 18
inductive InterledgerKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
