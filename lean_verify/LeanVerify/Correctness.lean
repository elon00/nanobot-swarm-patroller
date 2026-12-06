import LeanVerify.Security
namespace LeanVerify
theorem nanobot_swarm_patroller_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : nanobot_swarm_patrollerMint st amt val = some st') :
    st'.totalSupply <= nanobot_swarm_patrollerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold nanobot_swarm_patrollerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem nanobot_swarm_patroller_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : nanobot_swarm_patrollerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold nanobot_swarm_patrollerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
