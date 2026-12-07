-- Grounded in enzymatic-reaction-gate (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def enzymatic_reaction_gateUnitCostWei : Nat := 100000
def enzymatic_reaction_gateMaxCap : Nat := 10000
def enzymatic_reaction_gateDecimals : Nat := 18
inductive EnzymaticReactionGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
