import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dao_reputation_staking_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dao_reputation_staking_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
