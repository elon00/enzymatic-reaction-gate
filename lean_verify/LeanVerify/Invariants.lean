import LeanVerify.Transitions
namespace LeanVerify
def enzymatic_reaction_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= enzymatic_reaction_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
