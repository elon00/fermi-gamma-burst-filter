-- Grounded in fermi-gamma-burst-filter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fermi_gamma_burst_filterUnitCostWei : Nat := 100000
def fermi_gamma_burst_filterMaxCap : Nat := 10000
def fermi_gamma_burst_filterDecimals : Nat := 18
inductive FermiGammaBurstFilterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
