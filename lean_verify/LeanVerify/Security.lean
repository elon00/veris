import LeanVerify.Invariants
namespace LeanVerify
theorem veris_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : verisMint st amt val = none := by
  simp [verisMint, hLock]

theorem veris_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * verisUnitCostWei) : verisMint st amt val = none := by
  unfold verisMint
  simp [Nat.not_le_of_lt hUnder]

theorem veris_zero_owner_rejected (st : ContractState) :
    verisAcceptOwner st 0 = none := by
  simp [verisAcceptOwner]
end LeanVerify
