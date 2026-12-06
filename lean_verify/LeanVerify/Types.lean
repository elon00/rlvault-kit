-- Grounded in rlvault-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rlvault_kitUnitCostWei : Nat := 100000
def rlvault_kitMaxCap : Nat := 10000
def rlvault_kitDecimals : Nat := 18
inductive RlvaultKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
