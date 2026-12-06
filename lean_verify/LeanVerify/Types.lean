-- Grounded in somnia-intent-routing-ai (contracts/SOMINTProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_intent_routing_aiUnitCostWei : Nat := 100000
def somnia_intent_routing_aiMaxCap : Nat := 10000
def somnia_intent_routing_aiDecimals : Nat := 9
inductive SomniaIntentRoutingAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
