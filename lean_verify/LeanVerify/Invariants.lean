import LeanVerify.Transitions
namespace LeanVerify
def urbanasset_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= urbanasset_aiQuotaCap
end LeanVerify
