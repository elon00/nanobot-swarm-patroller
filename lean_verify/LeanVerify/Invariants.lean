import LeanVerify.Transitions
namespace LeanVerify
def nanobot_swarm_patrollerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nanobot_swarm_patrollerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
