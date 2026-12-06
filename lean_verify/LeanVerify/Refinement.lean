import LeanVerify.Correctness
namespace LeanVerify
def somnia_intent_routing_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_intent_routing_aiMint somnia_intent_routing_aiInit 2 (2 * somnia_intent_routing_aiUnitCostWei)).isSome = true := by decide
example : somnia_intent_routing_aiMint { somnia_intent_routing_aiInit with locked := 2 } 1 somnia_intent_routing_aiUnitCostWei = none := by decide
example : somnia_intent_routing_aiAcceptOwner somnia_intent_routing_aiInit 0 = none := by decide
end LeanVerify
