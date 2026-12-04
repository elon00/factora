import LeanVerify.Invariants
namespace LeanVerify
theorem factora_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : factoraMint st amt val = none := by
  simp [factoraMint, hLock]

theorem factora_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * factoraUnitCostWei) : factoraMint st amt val = none := by
  unfold factoraMint
  simp [Nat.not_le_of_lt hUnder]

theorem factora_zero_owner_rejected (st : ContractState) :
    factoraAcceptOwner st 0 = none := by
  simp [factoraAcceptOwner]
end LeanVerify
