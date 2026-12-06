import LeanVerify.Correctness
namespace LeanVerify
def nanobot_swarm_patrollerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nanobot_swarm_patrollerMint nanobot_swarm_patrollerInit 2 (2 * nanobot_swarm_patrollerUnitCostWei)).isSome = true := by decide
example : nanobot_swarm_patrollerMint { nanobot_swarm_patrollerInit with locked := 2 } 1 nanobot_swarm_patrollerUnitCostWei = none := by decide
example : nanobot_swarm_patrollerAcceptOwner nanobot_swarm_patrollerInit 0 = none := by decide
end LeanVerify
