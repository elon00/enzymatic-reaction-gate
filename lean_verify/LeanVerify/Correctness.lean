import LeanVerify.Security
namespace LeanVerify
theorem enzymatic_reaction_gate_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : enzymatic_reaction_gateMint st amt val = some st') :
    st'.totalSupply <= enzymatic_reaction_gateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold enzymatic_reaction_gateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem enzymatic_reaction_gate_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : enzymatic_reaction_gateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold enzymatic_reaction_gateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
