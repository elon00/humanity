import LeanVerify.Transitions
namespace LeanVerify
def humanitySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= humanityMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
