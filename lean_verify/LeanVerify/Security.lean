import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_intent_routing_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_intent_routing_aiMint st amt val = none := by
  simp [somnia_intent_routing_aiMint, hLock]

theorem somnia_intent_routing_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_intent_routing_aiUnitCostWei) : somnia_intent_routing_aiMint st amt val = none := by
  unfold somnia_intent_routing_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_intent_routing_ai_zero_owner_rejected (st : ContractState) :
    somnia_intent_routing_aiAcceptOwner st 0 = none := by
  simp [somnia_intent_routing_aiAcceptOwner]
end LeanVerify
