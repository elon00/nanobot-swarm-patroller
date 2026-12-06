-- Grounded in nanobot-swarm-patroller (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nanobot_swarm_patrollerUnitCostWei : Nat := 100000
def nanobot_swarm_patrollerMaxCap : Nat := 10000
def nanobot_swarm_patrollerDecimals : Nat := 18
inductive NanobotSwarmPatrollerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
