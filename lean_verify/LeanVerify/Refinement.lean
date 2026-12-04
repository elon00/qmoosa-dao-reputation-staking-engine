import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_dao_reputation_staking_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_dao_reputation_staking_engineMint qmoosa_dao_reputation_staking_engineInit 2 (2 * qmoosa_dao_reputation_staking_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_dao_reputation_staking_engineMint { qmoosa_dao_reputation_staking_engineInit with locked := 2 } 1 qmoosa_dao_reputation_staking_engineUnitCostWei = none := by decide
example : qmoosa_dao_reputation_staking_engineAcceptOwner qmoosa_dao_reputation_staking_engineInit 0 = none := by decide
end LeanVerify
