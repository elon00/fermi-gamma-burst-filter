import LeanVerify.Invariants
namespace LeanVerify
theorem fermi_gamma_burst_filter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fermi_gamma_burst_filterMint st amt val = none := by
  simp [fermi_gamma_burst_filterMint, hLock]

theorem fermi_gamma_burst_filter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fermi_gamma_burst_filterUnitCostWei) : fermi_gamma_burst_filterMint st amt val = none := by
  unfold fermi_gamma_burst_filterMint
  simp [Nat.not_le_of_lt hUnder]

theorem fermi_gamma_burst_filter_zero_owner_rejected (st : ContractState) :
    fermi_gamma_burst_filterAcceptOwner st 0 = none := by
  simp [fermi_gamma_burst_filterAcceptOwner]
end LeanVerify
