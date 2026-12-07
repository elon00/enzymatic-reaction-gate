import LeanVerify.Correctness
namespace LeanVerify
def enzymatic_reaction_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (enzymatic_reaction_gateMint enzymatic_reaction_gateInit 2 (2 * enzymatic_reaction_gateUnitCostWei)).isSome = true := by decide
example : enzymatic_reaction_gateMint { enzymatic_reaction_gateInit with locked := 2 } 1 enzymatic_reaction_gateUnitCostWei = none := by decide
example : enzymatic_reaction_gateAcceptOwner enzymatic_reaction_gateInit 0 = none := by decide
end LeanVerify
