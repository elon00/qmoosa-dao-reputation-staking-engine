-- Grounded in qmoosa-dao-reputation-staking-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dao_reputation_staking_engineUnitCostWei : Nat := 100000
def qmoosa_dao_reputation_staking_engineMaxCap : Nat := 10000
def qmoosa_dao_reputation_staking_engineDecimals : Nat := 18
inductive QmoosaDaoReputationStakingEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
