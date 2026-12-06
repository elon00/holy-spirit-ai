import LeanVerify.Transitions
namespace LeanVerify
def holy_spirit_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= holy_spirit_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
