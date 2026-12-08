import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_amm_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_amm_testsMint st amt val = none := by
  simp [qmoosa_amm_testsMint, hLock]

theorem qmoosa_amm_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_amm_testsUnitCostWei) : qmoosa_amm_testsMint st amt val = none := by
  unfold qmoosa_amm_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_amm_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_amm_testsAcceptOwner st 0 = none := by
  simp [qmoosa_amm_testsAcceptOwner]
end LeanVerify
