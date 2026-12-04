-- Grounded in veris (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def verisUnitCostWei : Nat := 100000
def verisMaxCap : Nat := 10000
def verisDecimals : Nat := 18
inductive VerisErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
