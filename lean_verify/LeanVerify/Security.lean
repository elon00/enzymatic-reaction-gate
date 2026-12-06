import LeanVerify.Invariants
namespace LeanVerify
theorem enzymatic_reaction_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : enzymatic_reaction_gateMint st amt val = none := by
  simp [enzymatic_reaction_gateMint, hLock]

theorem enzymatic_reaction_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * enzymatic_reaction_gateUnitCostWei) : enzymatic_reaction_gateMint st amt val = none := by
  unfold enzymatic_reaction_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem enzymatic_reaction_gate_zero_owner_rejected (st : ContractState) :
    enzymatic_reaction_gateAcceptOwner st 0 = none := by
  simp [enzymatic_reaction_gateAcceptOwner]
end LeanVerify
