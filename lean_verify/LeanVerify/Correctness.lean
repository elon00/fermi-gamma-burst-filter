import LeanVerify.Security
namespace LeanVerify
theorem fermi_gamma_burst_filter_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : fermi_gamma_burst_filterMint st amt val = some st') :
    st'.totalSupply <= fermi_gamma_burst_filterMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold fermi_gamma_burst_filterMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem fermi_gamma_burst_filter_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : fermi_gamma_burst_filterMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold fermi_gamma_burst_filterMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
