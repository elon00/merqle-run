import LeanVerify.Invariants
namespace LeanVerify
theorem merqle_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : merqle_runMint st amt val = none := by
  simp [merqle_runMint, hLock]

theorem merqle_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * merqle_runUnitCostWei) : merqle_runMint st amt val = none := by
  unfold merqle_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem merqle_run_zero_owner_rejected (st : ContractState) :
    merqle_runAcceptOwner st 0 = none := by
  simp [merqle_runAcceptOwner]
end LeanVerify
