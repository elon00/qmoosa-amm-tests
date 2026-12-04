import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_amm_testsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_amm_testsMint qmoosa_amm_testsInit 2 (2 * qmoosa_amm_testsUnitCostWei)).isSome = true := by decide
example : qmoosa_amm_testsMint { qmoosa_amm_testsInit with locked := 2 } 1 qmoosa_amm_testsUnitCostWei = none := by decide
example : qmoosa_amm_testsAcceptOwner qmoosa_amm_testsInit 0 = none := by decide
end LeanVerify
