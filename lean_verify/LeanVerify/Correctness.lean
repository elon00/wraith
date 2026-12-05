import LeanVerify.Security
namespace LeanVerify
theorem wraith_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : wraithMint st amt val = some st') :
    st'.totalSupply <= wraithMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold wraithMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem wraith_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : wraithMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold wraithMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
