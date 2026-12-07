import LeanVerify.Transitions
namespace LeanVerify
def new_zealand_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= new_zealand_sovereign_aiQuotaCap
end LeanVerify
