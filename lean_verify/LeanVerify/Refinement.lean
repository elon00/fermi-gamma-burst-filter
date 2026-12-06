import LeanVerify.Correctness
namespace LeanVerify
def fermi_gamma_burst_filterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fermi_gamma_burst_filterMint fermi_gamma_burst_filterInit 2 (2 * fermi_gamma_burst_filterUnitCostWei)).isSome = true := by decide
example : fermi_gamma_burst_filterMint { fermi_gamma_burst_filterInit with locked := 2 } 1 fermi_gamma_burst_filterUnitCostWei = none := by decide
example : fermi_gamma_burst_filterAcceptOwner fermi_gamma_burst_filterInit 0 = none := by decide
end LeanVerify
