import LeanVerify.Security
namespace LeanVerify
theorem brass_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : brassMint st amt val = some st') :
    st'.totalSupply <= brassMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold brassMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem brass_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : brassMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold brassMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
