import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_amm_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_amm_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
