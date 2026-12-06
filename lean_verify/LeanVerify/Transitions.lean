import LeanVerify.State
namespace LeanVerify
def fermi_gamma_burst_filterMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * fermi_gamma_burst_filterUnitCostWei then none
  else if st.totalSupply + amount > fermi_gamma_burst_filterMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def fermi_gamma_burst_filterAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
