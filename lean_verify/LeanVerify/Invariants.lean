import LeanVerify.Transitions
namespace LeanVerify
def venezuela_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= venezuela_sovereign_aiQuotaCap
end LeanVerify
