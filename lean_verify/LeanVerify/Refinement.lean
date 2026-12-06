import LeanVerify.Correctness
namespace LeanVerify
def rlvault_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rlvault_kitMint rlvault_kitInit 2 (2 * rlvault_kitUnitCostWei)).isSome = true := by decide
example : rlvault_kitMint { rlvault_kitInit with locked := 2 } 1 rlvault_kitUnitCostWei = none := by decide
example : rlvault_kitAcceptOwner rlvault_kitInit 0 = none := by decide
end LeanVerify
