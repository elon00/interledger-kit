import LeanVerify.Invariants
namespace LeanVerify
theorem interledger_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : interledger_kitMint st amt val = none := by
  simp [interledger_kitMint, hLock]

theorem interledger_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * interledger_kitUnitCostWei) : interledger_kitMint st amt val = none := by
  unfold interledger_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem interledger_kit_zero_owner_rejected (st : ContractState) :
    interledger_kitAcceptOwner st 0 = none := by
  simp [interledger_kitAcceptOwner]
end LeanVerify
