import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dao_reputation_staking_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dao_reputation_staking_engineMint st amt val = none := by
  simp [qmoosa_dao_reputation_staking_engineMint, hLock]

theorem qmoosa_dao_reputation_staking_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dao_reputation_staking_engineUnitCostWei) : qmoosa_dao_reputation_staking_engineMint st amt val = none := by
  unfold qmoosa_dao_reputation_staking_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dao_reputation_staking_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_dao_reputation_staking_engineAcceptOwner st 0 = none := by
  simp [qmoosa_dao_reputation_staking_engineAcceptOwner]
end LeanVerify
