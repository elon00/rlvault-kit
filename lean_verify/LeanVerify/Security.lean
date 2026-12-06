import LeanVerify.Invariants
namespace LeanVerify
theorem rlvault_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rlvault_kitMint st amt val = none := by
  simp [rlvault_kitMint, hLock]

theorem rlvault_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rlvault_kitUnitCostWei) : rlvault_kitMint st amt val = none := by
  unfold rlvault_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem rlvault_kit_zero_owner_rejected (st : ContractState) :
    rlvault_kitAcceptOwner st 0 = none := by
  simp [rlvault_kitAcceptOwner]
end LeanVerify
