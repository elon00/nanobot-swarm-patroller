import LeanVerify.Invariants
namespace LeanVerify
theorem nanobot_swarm_patroller_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nanobot_swarm_patrollerMint st amt val = none := by
  simp [nanobot_swarm_patrollerMint, hLock]

theorem nanobot_swarm_patroller_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nanobot_swarm_patrollerUnitCostWei) : nanobot_swarm_patrollerMint st amt val = none := by
  unfold nanobot_swarm_patrollerMint
  simp [Nat.not_le_of_lt hUnder]

theorem nanobot_swarm_patroller_zero_owner_rejected (st : ContractState) :
    nanobot_swarm_patrollerAcceptOwner st 0 = none := by
  simp [nanobot_swarm_patrollerAcceptOwner]
end LeanVerify
