import LeanVerify.Invariants
namespace LeanVerify
theorem humanity_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : humanityMint st amt val = none := by
  simp [humanityMint, hLock]

theorem humanity_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * humanityUnitCostWei) : humanityMint st amt val = none := by
  unfold humanityMint
  simp [Nat.not_le_of_lt hUnder]

theorem humanity_zero_owner_rejected (st : ContractState) :
    humanityAcceptOwner st 0 = none := by
  simp [humanityAcceptOwner]
end LeanVerify
