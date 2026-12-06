import LeanVerify.Transitions
namespace LeanVerify
def fermi_gamma_burst_filterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fermi_gamma_burst_filterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
