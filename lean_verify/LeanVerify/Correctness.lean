import LeanVerify.Security
namespace LeanVerify
theorem humanity_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : humanityMint st amt val = some st') :
    st'.totalSupply <= humanityMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold humanityMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem humanity_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : humanityMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold humanityMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
